"""Coupon controller: access rules of `Coupons`."""
from controllers.access_controller import RoleRestrictedController
from models.coupon import Coupon
from schemas import coupon_schema


class CouponController(RoleRestrictedController):
    MODEL_CLASS = Coupon
    SCHEMA = coupon_schema
    READ_ROLES = ('Admin', 'God')
    WRITE_ROLES = ('Admin', 'God')
