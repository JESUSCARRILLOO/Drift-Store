"""ProductReturn input schema: field rules of `Returns`.

Generated from the real columns. Validation only: no HTTP, no SQL.
"""
from schemas.base_schema import (
    validate_datetime,
    validate_enum,
    validate_integer,
    validate_number,
    validate_string,
)

STATUS_OPTIONS = ('requested', 'approved', 'rejected', 'in_transit', 'received', 'inspected', 'refunded', 'closed')


def validate(data, partial=False):
    """Validate a return payload. partial=True (PATCH) checks only the fields sent."""
    validate_string(data, 'return_number', max_length=30, required=True, partial=partial)
    validate_integer(data, 'id_Order', minimum=1, required=True, partial=partial)
    validate_integer(data, 'id_User', minimum=1, required=True, partial=partial)
    if 'status' in data:
        validate_enum(data, 'status', STATUS_OPTIONS)
    validate_string(data, 'reason', max_length=255, required=True, partial=partial)
    validate_number(data, 'refund_amount', minimum=0, partial=partial)
    validate_string(data, 'currency', max_length=3, partial=partial)
    validate_integer(data, 'id_Payment', minimum=1, partial=partial)
    validate_integer(data, 'reviewed_by', minimum=1, partial=partial)
    validate_datetime(data, 'requested_at', partial=partial)
    validate_datetime(data, 'received_at', partial=partial)
    validate_datetime(data, 'refunded_at', partial=partial)
