"""CouponRedemption controller: access rules of `Coupon_Redemptions`."""
from controllers.access_controller import RoleRestrictedController
from models.coupon_redemption import CouponRedemption


class CouponRedemptionController(RoleRestrictedController):
    MODEL_CLASS = CouponRedemption
    READ_ROLES = ('Admin', 'God')
    WRITE_ROLES = ()  # never written through the API
