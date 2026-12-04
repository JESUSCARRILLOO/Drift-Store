"""Address model: one address stored on two servers.

`Address_General` (Tijuana: id, client, city, state) and `Address_Federated` (a FEDERATED
table pointing to Rosarito: house, unit, neighborhood, street, zipcode) share the same
id_Address. There is no transaction across servers, so the writes are ordered and
compensated by hand:

  create : insert Address_General, then Address_Federated with the same explicit id;
           if the second fails, delete the first.
  update : change Address_General, then Address_Federated; if the second fails,
           put the old Address_General values back.
  delete : delete Address_Federated first, then Address_General (never the reverse:
           a General row without its Federated row is the visible half-state).

Reads join both tables, so an id that exists on only one side is never returned.
"""
import logging

from mysql.connector import IntegrityError

from models.base_model import BaseModel

log = logging.getLogger(__name__)


class Address(BaseModel):
    TABLE_NAME = 'Address_General'
    ID_COLUMN = 'id_Address'
    GENERAL_COLUMNS = ('id_Client', 'City', 'State', 'Delivery_References')
    FEDERATED_COLUMNS = ('House_Num', 'Unit_Num', 'Neighborhood', 'Street', 'Zipcode')
    COLUMNS = GENERAL_COLUMNS + FEDERATED_COLUMNS

    _SELECT = (
        "SELECT g.`id_Address`, g.`id_Client`, g.`City`, g.`State`, g.`Delivery_References`, f.`House_Num`, f.`Unit_Num`, "
        "f.`Neighborhood`, f.`Street`, f.`Zipcode` "
        "FROM `Address_General` g JOIN `Address_Federated` f ON f.`id_Address` = g.`id_Address`"
    )

    def _split(self, data):
        general = {k: v for k, v in data.items() if k in self.GENERAL_COLUMNS}
        federated = {k: v for k, v in data.items() if k in self.FEDERATED_COLUMNS}
        return general, federated

    def _insert(self, table, values):
        columns = ', '.join(f'`{c}`' for c in values)
        placeholders = ', '.join(['%s'] * len(values))
        with self._cursor() as cur:
            cur.execute(f"INSERT INTO `{table}` ({columns}) VALUES ({placeholders})", tuple(values.values()))
            new_id = cur.lastrowid
        self.db_conn.commit()
        return new_id

    def _update(self, table, record_id, values):
        set_clause = ', '.join(f'`{c}` = %s' for c in values)
        with self._cursor() as cur:
            cur.execute(f"UPDATE `{table}` SET {set_clause} WHERE `id_Address` = %s",
                        tuple(values.values()) + (record_id,))
        self.db_conn.commit()

    def _remove(self, table, record_id):
        with self._cursor() as cur:
            cur.execute(f"DELETE FROM `{table}` WHERE `id_Address` = %s", (record_id,))
            deleted = cur.rowcount
        self.db_conn.commit()
        return deleted

    def create(self, data):
        data = self._filter(data)
        general, federated = self._split(data)
        try:
            new_id = self._insert('Address_General', general)
        except IntegrityError as error:
            self.db_conn.rollback()
            raise ValueError(self._integrity_message(error))
        try:
            self._insert('Address_Federated', {'id_Address': new_id, **federated})
        except Exception as error:
            self._compensate(lambda: self._remove('Address_General', new_id), new_id)
            if isinstance(error, IntegrityError):
                raise ValueError(self._integrity_message(error))
            raise
        return new_id

    def get_all(self, page=None, size=None):
        sql = self._SELECT + ' ORDER BY g.`id_Address`'
        params = ()
        if size:
            sql += ' LIMIT %s OFFSET %s'
            params = (size, (max(page or 1, 1) - 1) * size)
        with self._cursor(dictionary=True) as cur:
            cur.execute(sql, params)
            return cur.fetchall()

    def get_by_id(self, record_id):
        with self._cursor(dictionary=True) as cur:
            cur.execute(self._SELECT + ' WHERE g.`id_Address` = %s', (record_id,))
            return cur.fetchone()

    def update(self, record_id, data):
        data = self._filter(data)
        current = self.get_by_id(record_id)
        if current is None:
            return self.NOT_FOUND
        changed = {k: v for k, v in data.items() if current.get(k) != v}
        if not changed:
            return self.UNCHANGED
        general, federated = self._split(changed)
        try:
            if general:
                self._update('Address_General', record_id, general)
            if federated:
                try:
                    self._update('Address_Federated', record_id, federated)
                except Exception:
                    if general:
                        old = {k: current[k] for k in general}
                        self._compensate(lambda: self._update('Address_General', record_id, old), record_id)
                    raise
        except IntegrityError as error:
            self.db_conn.rollback()
            raise ValueError(self._integrity_message(error))
        return self.UPDATED

    def delete(self, record_id):
        if self.get_by_id(record_id) is None:
            return False
        try:
            self._remove('Address_Federated', record_id)
            return self._remove('Address_General', record_id) > 0
        except IntegrityError as error:
            self.db_conn.rollback()
            raise ValueError(self._integrity_message(error))

    def _compensate(self, undo, record_id):
        """Undo the first half of a two-server write. A failure here is logged, not hidden."""
        try:
            self.db_conn.rollback()
            undo()
        except Exception:
            log.exception('Address %s: could not undo the first half of a two-server write', record_id)
