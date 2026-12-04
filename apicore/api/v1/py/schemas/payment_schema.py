"""Payment input schema: field rules of `Payments`.

Generated from the real columns. Validation only: no HTTP, no SQL.
"""
from schemas.base_schema import (
    validate_datetime,
    validate_enum,
    validate_integer,
    validate_number,
    validate_string,
    validate_text,
)

PAYMENT_METHOD_OPTIONS = ('card', 'spei', 'oxxo_cash', 'cash_on_delivery', 'store_credit', 'other')
STATUS_OPTIONS = ('pending', 'authorized', 'captured', 'failed', 'cancelled', 'refunded', 'partially_refunded')


def validate(data, partial=False):
    """Validate a payment payload. partial=True (PATCH) checks only the fields sent."""
    validate_integer(data, 'id_Order', minimum=1, required=True, partial=partial)
    validate_enum(data, 'payment_method', PAYMENT_METHOD_OPTIONS, partial)
    validate_string(data, 'provider', max_length=50, partial=partial)
    validate_string(data, 'provider_transaction_id', max_length=128, partial=partial)
    validate_string(data, 'idempotency_key', max_length=128, partial=partial)
    if 'status' in data:
        validate_enum(data, 'status', STATUS_OPTIONS)
    validate_string(data, 'currency', max_length=3, partial=partial)
    validate_number(data, 'amount', minimum=0, required=True, partial=partial)
    validate_number(data, 'refunded_amount', minimum=0, partial=partial)
    validate_datetime(data, 'paid_at', partial=partial)
    validate_string(data, 'failure_reason', max_length=255, partial=partial)
    validate_text(data, 'metadata', partial=partial)
