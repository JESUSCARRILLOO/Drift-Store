"""ProductReturn model: table definition of `Returns`.

Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class ProductReturn(BaseModel):
    TABLE_NAME = 'Returns'
    ID_COLUMN = 'id_Return'
    COLUMNS = (
        'return_number',
        'id_Order',
        'id_User',
        'status',
        'reason',
        'refund_amount',
        'currency',
        'id_Payment',
        'reviewed_by',
        'requested_at',
        'received_at',
        'refunded_at',
    )
