"""Store model: SQL of the Drift Store web (/api/store).

Layer: models. Every query is scoped by the caller's id_User or id_Client, so a
customer only ever reads or writes its own rows (the ownership rule lives here
and in StoreController, not in the generic admin CRUD).

Prices come from the view `Store_Catalog` (web id + size -> id_Product, Price),
never from the browser. The shipping snapshot of an order is filled by the
trigger trg_orders_before_insert_address from id_Address (half of the address
lives in Rosarito, read through Address_Federated).
"""
import secrets
import uuid

from mysql.connector import Error as MySQLError
from mysql.connector import IntegrityError

from models.base_model import BaseModel


class DuplicateError(Exception):
    """A unique key already exists (email, username or idempotency key)."""


class OutOfStockError(Exception):
    """sp_reserve_inventory refused a line (no stock row or not enough available)."""

    def __init__(self, name):
        super().__init__(name)
        self.name = name


class StoreModel(BaseModel):
    TABLE_NAME = None

    # --- customers -------------------------------------------------------------

    def get_user_by_email(self, email):
        with self._cursor(dictionary=True) as cur:
            cur.execute(
                "SELECT `id_User`, `password_hash`, `status`, `UserRole`, `Name`, `id_Client` "
                "FROM `User` WHERE `Email` = %s", (email,))
            return cur.fetchone()

    def get_user(self, user_id):
        with self._cursor(dictionary=True) as cur:
            cur.execute(
                "SELECT `id_User`, `status`, `UserRole`, `Name`, `id_Client` "
                "FROM `User` WHERE `id_User` = %s", (user_id,))
            return cur.fetchone()

    def touch_login(self, user_id):
        with self._cursor() as cur:
            cur.execute("UPDATE `User` SET `last_login_at` = UTC_TIMESTAMP() WHERE `id_User` = %s",
                        (user_id,))
        self.db_conn.commit()

    def create_customer(self, client, user):
        """Insert Client and User in one transaction. Returns (id_User, id_Client)."""
        try:
            with self._cursor() as cur:
                cur.execute(
                    "INSERT INTO `Client` (`Name`, `Last_Name`, `Phone_Number`) VALUES (%s, %s, %s)",
                    (client['Name'], client['Last_Name'], client['Phone_Number']))
                client_id = cur.lastrowid
                cur.execute(
                    "INSERT INTO `User` (`UserName`, `password_hash`, `Email`, `Name`, `Paternal_Surname`, "
                    "`Maternal_Surname`, `id_Client`, `UserRole`, `status`, `created_at`, `updated_at`) "
                    "VALUES (%s, %s, %s, %s, %s, %s, %s, 'User', 'Active', UTC_TIMESTAMP(), UTC_TIMESTAMP())",
                    (user['UserName'], user['password_hash'], user['Email'], user['Name'],
                     user['Paternal_Surname'], user['Maternal_Surname'], client_id))
                user_id = cur.lastrowid
            self.db_conn.commit()
            return user_id, client_id
        except IntegrityError as error:
            self.db_conn.rollback()
            if getattr(error, 'errno', None) == 1062:
                raise DuplicateError('duplicate') from error
            raise

    def delete_customer(self, user_id, client_id):
        """Undo create_customer when the address could not be stored."""
        try:
            with self._cursor() as cur:
                cur.execute("DELETE FROM `User` WHERE `id_User` = %s", (user_id,))
                cur.execute("DELETE FROM `Client` WHERE `id_Client` = %s", (client_id,))
            self.db_conn.commit()
        except MySQLError:
            self.db_conn.rollback()
            raise

    def latest_address(self, client_id):
        """(id_Address, Delivery_References) of the newest complete address of a client, or None."""
        with self._cursor() as cur:
            cur.execute(
                "SELECT g.`id_Address`, g.`Delivery_References` FROM `Address_General` g "
                "JOIN `Address_Federated` f ON f.`id_Address` = g.`id_Address` "
                "WHERE g.`id_Client` = %s ORDER BY g.`id_Address` DESC LIMIT 1", (client_id,))
            row = cur.fetchone()
        return (row[0], row[1]) if row else None

    def warehouse_for(self, product_id):
        """Active warehouse with a stock row for the product (best priority, most available), or None."""
        with self._cursor() as cur:
            cur.execute(
                "SELECT s.`id_Warehouse` FROM `Inventory_Stock` s "
                "JOIN `Warehouses` w ON w.`id_Warehouse` = s.`id_Warehouse` "
                "WHERE s.`id_Product` = %s AND w.`is_active` = 1 "
                "ORDER BY w.`priority`, s.`available` DESC LIMIT 1", (product_id,))
            row = cur.fetchone()
        return row[0] if row else None

    # --- catalog ---------------------------------------------------------------

    def catalog_lookup(self, pairs):
        """{(web_id, size): row} for the requested (web id, size) pairs."""
        if not pairs:
            return {}
        where = ' OR '.join(['(`web_id` = %s AND `mx_size` = %s)'] * len(pairs))
        params = [value for pair in pairs for value in pair]
        with self._cursor(dictionary=True) as cur:
            cur.execute(
                "SELECT `web_id`, `mx_size`, `id_Product`, `Price`, `name` FROM `Store_Catalog` "
                f"WHERE {where}", params)
            rows = cur.fetchall()
        return {(int(r['web_id']), float(r['mx_size'])): r for r in rows}

    # --- orders ----------------------------------------------------------------

    def order_id_by_key(self, user_id, key):
        with self._cursor() as cur:
            cur.execute("SELECT `id_Order` FROM `Orders` WHERE `idempotency_key` = %s AND `id_User` = %s",
                        (key, user_id))
            row = cur.fetchone()
        return row[0] if row else None

    def create_paid_order(self, user_id, client_id, address_id, key, lines, subtotal, references=None):
        """Orders + Order_Items + stock (reserve + confirm) + Payments (simulated) + status history,
        all in ONE transaction: if any step fails nothing is kept.

        lines: [{'id_Product', 'id_Warehouse', 'name', 'sku', 'unit_price', 'quantity'}]. Returns id_Order.
        Raises DuplicateError when the idempotency key was used meanwhile and
        OutOfStockError when a line has not enough stock.
        """
        total = subtotal  # free shipping (subtotal > 999) and prices include VAT
        try:
            with self._cursor() as cur:
                cur.execute(
                    "INSERT INTO `Orders` (`order_number`, `id_User`, `id_Client`, `idempotency_key`, `status`, "
                    "`currency`, `subtotal_amount`, `discount_amount`, `shipping_amount`, `tax_amount`, "
                    "`total_amount`, `id_Address`, `shipping_references`, `placed_at`, `paid_at`) "
                    "VALUES (%s, %s, %s, %s, 'paid', 'MXN', %s, 0, 0, 0, %s, %s, %s, UTC_TIMESTAMP(), UTC_TIMESTAMP())",
                    ('TMP-' + secrets.token_hex(12), user_id, client_id, key, subtotal, total, address_id,
                     references or None))
                order_id = cur.lastrowid
                cur.execute("UPDATE `Orders` SET `order_number` = CONCAT('DRIFT-', LPAD(`id_Order`, 5, '0')) "
                            "WHERE `id_Order` = %s", (order_id,))
                for line in lines:
                    cur.execute(
                        "INSERT INTO `Order_Items` (`id_Order`, `id_Product`, `id_Warehouse`, "
                        "`product_description_snapshot`, `sku_snapshot`, `unit_price`, `quantity`, `discount_amount`) "
                        "VALUES (%s, %s, %s, %s, %s, %s, %s, 0)",
                        (order_id, line['id_Product'], line['id_Warehouse'], line['name'], line['sku'],
                         line['unit_price'], line['quantity']))
                # Stock: always in id_Product order (same lock order for every buyer, no deadlocks).
                # The procedures use a SAVEPOINT inside this transaction and never COMMIT.
                for line in sorted(lines, key=lambda item: item['id_Product']):
                    try:
                        cur.execute("CALL `sp_reserve_inventory`(%s, %s, %s, %s, %s, %s, 15, @drift_rid)",
                                    (line['id_Product'], line['id_Warehouse'], line['quantity'],
                                     order_id, user_id, str(uuid.uuid4())))
                        cur.execute("SELECT @drift_rid")
                        reservation_id = cur.fetchone()[0]
                        cur.execute("CALL `sp_confirm_reservation`(%s, %s, %s)", (reservation_id, order_id, user_id))
                    except MySQLError as error:
                        if getattr(error, 'sqlstate', None) == '45000':
                            raise OutOfStockError(line['name']) from error
                        raise
                cur.execute(
                    "INSERT INTO `Payments` (`id_Order`, `payment_method`, `provider`, `provider_transaction_id`, "
                    "`idempotency_key`, `status`, `currency`, `amount`, `refunded_amount`, `paid_at`) "
                    "VALUES (%s, 'card', 'simulado', %s, %s, 'captured', 'MXN', %s, 0, UTC_TIMESTAMP())",
                    (order_id, 'SIM-' + secrets.token_hex(8), ('pay:' + key)[:128], total))
                cur.execute(
                    "INSERT INTO `Order_Status_History` (`id_Order`, `from_status`, `to_status`, `changed_by`, `reason`) "
                    "VALUES (%s, NULL, 'paid', %s, 'Pago simulado desde la web (sin Stripe)')",
                    (order_id, user_id))
            self.db_conn.commit()
            return order_id
        except IntegrityError as error:
            self.db_conn.rollback()
            if getattr(error, 'errno', None) == 1062:
                raise DuplicateError('duplicate') from error
            raise
        except (MySQLError, OutOfStockError):
            self.db_conn.rollback()
            raise

    def _in(self, sql, ids):
        if not ids:
            return []
        marks = ', '.join(['%s'] * len(ids))
        with self._cursor(dictionary=True) as cur:
            cur.execute(sql.format(ids=marks), list(ids))
            return cur.fetchall()

    def orders_of_user(self, user_id, limit=50):
        """Orders of one user with items, shipments and returns (plain rows)."""
        with self._cursor(dictionary=True) as cur:
            cur.execute(
                "SELECT `id_Order`, `order_number`, `status`, `total_amount`, `placed_at` FROM `Orders` "
                "WHERE `id_User` = %s ORDER BY `placed_at` DESC, `id_Order` DESC LIMIT %s", (user_id, limit))
            orders = cur.fetchall()
        ids = [o['id_Order'] for o in orders]
        items = self._in(
            "SELECT oi.`id_OrderItem`, oi.`id_Order`, oi.`product_description_snapshot` AS name, "
            "oi.`quantity`, s.`MX_Size` AS size FROM `Order_Items` oi "
            "LEFT JOIN `Products` p ON p.`id_Product` = oi.`id_Product` "
            "LEFT JOIN `Size` s ON s.`id_Size` = p.`id_Size` "
            "WHERE oi.`id_Order` IN ({ids}) ORDER BY oi.`id_OrderItem`", ids)
        shipments = self._in(
            "SELECT `id_Shipment`, `id_Order`, `status`, `carrier`, `tracking_number` FROM `Shipments` "
            "WHERE `id_Order` IN ({ids}) ORDER BY `id_Shipment`", ids)
        shipment_items = self._in(
            "SELECT `id_Shipment`, `id_OrderItem`, `quantity` FROM `Shipment_Items` WHERE `id_Shipment` IN ({ids})",
            [s['id_Shipment'] for s in shipments])
        returns = self._in(
            "SELECT `id_Return`, `id_Order`, `return_number`, `status` FROM `Returns` "
            "WHERE `id_Order` IN ({ids}) ORDER BY `id_Return`", ids)
        return_items = self._in(
            "SELECT `id_Return`, `id_OrderItem`, `quantity` FROM `Return_Items` WHERE `id_Return` IN ({ids})",
            [r['id_Return'] for r in returns])
        return orders, items, shipments, shipment_items, returns, return_items
