"""InventoryStock model: table definition of `Inventory_Stock`.

Read-only through the API (ledger table). Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class InventoryStock(BaseModel):
    TABLE_NAME = 'Inventory_Stock'
    ID_COLUMN = 'id_Stock'
    COLUMNS = (
        'id_Product',
        'id_Warehouse',
        'on_hand',
        'reserved',
        'committed',
        'reorder_point',
    )
