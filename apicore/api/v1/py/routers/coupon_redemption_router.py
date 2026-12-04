"""CouponRedemption routes: wires `/coupon-redemptions` to CouponRedemptionController."""
from controllers.coupon_redemption_controller import CouponRedemptionController


def register_routes(router):
    router.add_crud_routes('/coupon-redemptions', CouponRedemptionController, 'Coupon redemption', read_only=True)
