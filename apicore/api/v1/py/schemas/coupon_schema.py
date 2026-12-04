"""Coupon input schema: field rules of `Coupons`.

Generated from the real columns. Validation only: no HTTP, no SQL.
"""
from schemas.base_schema import (
    validate_boolean,
    validate_datetime,
    validate_enum,
    validate_integer,
    validate_number,
    validate_string,
)

DISCOUNT_TYPE_OPTIONS = ('percentage', 'fixed_amount')


def validate(data, partial=False):
    """Validate a coupon payload. partial=True (PATCH) checks only the fields sent."""
    validate_string(data, 'code', max_length=50, required=True, partial=partial)
    validate_string(data, 'description', max_length=255, partial=partial)
    validate_enum(data, 'discount_type', DISCOUNT_TYPE_OPTIONS, partial)
    validate_number(data, 'discount_value', minimum=0, required=True, partial=partial)
    validate_number(data, 'min_order_amount', minimum=0, partial=partial)
    validate_number(data, 'max_discount_amount', minimum=0, partial=partial)
    validate_integer(data, 'usage_limit_total', minimum=0, partial=partial)
    validate_integer(data, 'usage_limit_per_user', minimum=0, partial=partial)
    validate_datetime(data, 'starts_at', required=True, partial=partial)
    validate_datetime(data, 'expires_at', required=True, partial=partial)
    validate_boolean(data, 'is_active', partial=partial)
