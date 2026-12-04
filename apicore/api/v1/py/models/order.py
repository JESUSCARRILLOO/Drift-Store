"""Order model: table definition of `Orders`.

Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class Order(BaseModel):
    TABLE_NAME = 'Orders'
    ID_COLUMN = 'id_Order'
    COLUMNS = (
        'order_number',
        'id_User',
        'id_Client',
        'idempotency_key',
        'status',
        'currency',
        'subtotal_amount',
        'discount_amount',
        'shipping_amount',
        'tax_amount',
        'total_amount',
        'id_Coupon',
        'coupon_code_snapshot',
        'id_Address',
        'shipping_recipient_name',
        'shipping_recipient_phone',
        'shipping_street',
        'shipping_exterior_number',
        'shipping_interior_number',
        'shipping_neighborhood',
        'shipping_city',
        'shipping_state',
        'shipping_postal_code',
        'shipping_references',
        'notes',
        'placed_at',
        'paid_at',
        'cancelled_at',
    )
