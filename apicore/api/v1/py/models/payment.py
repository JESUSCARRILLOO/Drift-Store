"""Payment model: table definition of `Payments`.

Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class Payment(BaseModel):
    TABLE_NAME = 'Payments'
    ID_COLUMN = 'id_Payment'
    COLUMNS = (
        'id_Order',
        'payment_method',
        'provider',
        'provider_transaction_id',
        'idempotency_key',
        'status',
        'currency',
        'amount',
        'refunded_amount',
        'paid_at',
        'failure_reason',
        'metadata',
    )
