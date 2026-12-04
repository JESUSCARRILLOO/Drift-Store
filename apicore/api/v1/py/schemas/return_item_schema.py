"""ReturnItem input schema: field rules of `Return_Items`.

Generated from the real columns. Validation only: no HTTP, no SQL.
"""
from schemas.base_schema import (
    validate_boolean,
    validate_datetime,
    validate_enum,
    validate_integer,
    validate_number,
)

CONDITION_STATUS_OPTIONS = ('unopened', 'like_new', 'worn', 'damaged', 'defective')


def validate(data, partial=False):
    """Validate a return item payload. partial=True (PATCH) checks only the fields sent."""
    validate_integer(data, 'id_Return', minimum=1, required=True, partial=partial)
    validate_integer(data, 'id_OrderItem', minimum=1, required=True, partial=partial)
    validate_integer(data, 'quantity', minimum=0, required=True, partial=partial)
    if 'condition_status' in data:
        validate_enum(data, 'condition_status', CONDITION_STATUS_OPTIONS)
    validate_boolean(data, 'restockable', partial=partial)
    validate_integer(data, 'restocked_warehouse_id', minimum=1, partial=partial)
    validate_datetime(data, 'restocked_at', partial=partial)
    validate_number(data, 'refund_line_amount', minimum=0, partial=partial)
