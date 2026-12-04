"""CouponRedemption model: table definition of `Coupon_Redemptions`.

Read-only through the API (ledger table). Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class CouponRedemption(BaseModel):
    TABLE_NAME = 'Coupon_Redemptions'
    ID_COLUMN = 'id_Redemption'
    COLUMNS = (
        'id_Coupon',
        'id_Order',
        'id_User',
        'discount_applied',
        'redeemed_at',
    )
