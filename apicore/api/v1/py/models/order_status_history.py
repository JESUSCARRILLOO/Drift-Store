"""OrderStatusHistory model: table definition of `Order_Status_History`.

Read-only through the API (ledger table). Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class OrderStatusHistory(BaseModel):
    TABLE_NAME = 'Order_Status_History'
    ID_COLUMN = 'id_History'
    COLUMNS = (
        'id_Order',
        'from_status',
        'to_status',
        'changed_by',
        'reason',
    )
