"""Coupon routes: wires `/coupons` to CouponController."""
from controllers.coupon_controller import CouponController


def register_routes(router):
    router.add_crud_routes('/coupons', CouponController, 'Coupon')
