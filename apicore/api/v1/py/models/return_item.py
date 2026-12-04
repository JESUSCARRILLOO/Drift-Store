"""ReturnItem model: table definition of `Return_Items`.

Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class ReturnItem(BaseModel):
    TABLE_NAME = 'Return_Items'
    ID_COLUMN = 'id_ReturnItem'
    COLUMNS = (
        'id_Return',
        'id_OrderItem',
        'quantity',
        'condition_status',
        'restockable',
        'restocked_warehouse_id',
        'restocked_at',
        'refund_line_amount',
    )
