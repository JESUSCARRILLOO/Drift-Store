"""ShipmentItem input schema: field rules of `Shipment_Items`.

Generated from the real columns. Validation only: no HTTP, no SQL.
"""
from schemas.base_schema import (
    validate_integer,
)


def validate(data, partial=False):
    """Validate a shipment item payload. partial=True (PATCH) checks only the fields sent."""
    validate_integer(data, 'id_Shipment', minimum=1, required=True, partial=partial)
    validate_integer(data, 'id_OrderItem', minimum=1, required=True, partial=partial)
    validate_integer(data, 'quantity', minimum=0, required=True, partial=partial)
