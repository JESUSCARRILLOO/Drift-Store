"""Order input schema: field rules of `Orders`.

Generated from the real columns. Validation only: no HTTP, no SQL.
"""
from schemas.base_schema import (
    validate_datetime,
    validate_enum,
    validate_integer,
    validate_number,
    validate_string,
)

STATUS_OPTIONS = ('pending_payment', 'paid', 'processing', 'partially_shipped', 'shipped', 'delivered', 'cancelled', 'refunded', 'partially_refunded')


def validate(data, partial=False):
    """Validate a order payload. partial=True (PATCH) checks only the fields sent."""
    validate_string(data, 'order_number', max_length=30, required=True, partial=partial)
    validate_integer(data, 'id_User', minimum=1, required=True, partial=partial)
    validate_integer(data, 'id_Client', minimum=1, partial=partial)
    validate_string(data, 'idempotency_key', max_length=128, required=True, partial=partial)
    if 'status' in data:
        validate_enum(data, 'status', STATUS_OPTIONS)
    validate_string(data, 'currency', max_length=3, partial=partial)
    validate_number(data, 'subtotal_amount', minimum=0, partial=partial)
    validate_number(data, 'discount_amount', minimum=0, partial=partial)
    validate_number(data, 'shipping_amount', minimum=0, partial=partial)
    validate_number(data, 'tax_amount', minimum=0, partial=partial)
    validate_number(data, 'total_amount', minimum=0, partial=partial)
    validate_integer(data, 'id_Coupon', minimum=1, partial=partial)
    validate_string(data, 'coupon_code_snapshot', max_length=50, partial=partial)
    validate_integer(data, 'id_Address', minimum=1, partial=partial)
    validate_string(data, 'shipping_recipient_name', max_length=150, partial=partial)
    validate_string(data, 'shipping_recipient_phone', max_length=30, partial=partial)
    validate_string(data, 'shipping_street', max_length=150, partial=partial)
    validate_string(data, 'shipping_exterior_number', max_length=30, partial=partial)
    validate_string(data, 'shipping_interior_number', max_length=30, partial=partial)
    validate_string(data, 'shipping_neighborhood', max_length=120, partial=partial)
    validate_string(data, 'shipping_city', max_length=100, partial=partial)
    validate_string(data, 'shipping_state', max_length=100, partial=partial)
    validate_string(data, 'shipping_postal_code', max_length=15, partial=partial)
    validate_string(data, 'shipping_references', max_length=255, partial=partial)
    validate_string(data, 'notes', max_length=500, partial=partial)
    validate_datetime(data, 'placed_at', partial=partial)
    validate_datetime(data, 'paid_at', partial=partial)
    validate_datetime(data, 'cancelled_at', partial=partial)
