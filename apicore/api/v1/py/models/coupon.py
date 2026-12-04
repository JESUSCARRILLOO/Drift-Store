"""Coupon model: table definition of `Coupons`.

Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class Coupon(BaseModel):
    TABLE_NAME = 'Coupons'
    ID_COLUMN = 'id_Coupon'
    COLUMNS = (
        'code',
        'description',
        'discount_type',
        'discount_value',
        'min_order_amount',
        'max_discount_amount',
        'usage_limit_total',
        'usage_limit_per_user',
        'starts_at',
        'expires_at',
        'is_active',
    )
