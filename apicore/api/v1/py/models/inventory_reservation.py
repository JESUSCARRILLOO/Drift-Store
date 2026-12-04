"""InventoryReservation model: table definition of `Inventory_Reservations`.

Read-only through the API (ledger table). Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class InventoryReservation(BaseModel):
    TABLE_NAME = 'Inventory_Reservations'
    ID_COLUMN = 'id_Reservation'
    COLUMNS = (
        'id_Stock',
        'id_Product',
        'id_Warehouse',
        'id_Order',
        'id_User',
        'reservation_token',
        'quantity',
        'status',
        'expires_at',
        'confirmed_at',
        'released_at',
    )
