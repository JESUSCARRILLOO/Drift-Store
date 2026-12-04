"""InventoryMovement model: table definition of `Inventory_Movements`.

Read-only through the API (ledger table). Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class InventoryMovement(BaseModel):
    TABLE_NAME = 'Inventory_Movements'
    ID_COLUMN = 'id_Movement'
    COLUMNS = (
        'id_Stock',
        'id_Product',
        'id_Warehouse',
        'movement_type',
        'quantity',
        'delta_on_hand',
        'delta_reserved',
        'delta_committed',
        'on_hand_after',
        'reserved_after',
        'committed_after',
        'reference_type',
        'reference_id',
        'reason',
        'created_by',
    )
