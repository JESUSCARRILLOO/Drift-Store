"""Shipment input schema: field rules of `Shipments`.

Generated from the real columns. Validation only: no HTTP, no SQL.
"""
from schemas.base_schema import (
    validate_datetime,
    validate_enum,
    validate_integer,
    validate_number,
    validate_string,
)

STATUS_OPTIONS = ('pending', 'label_created', 'in_transit', 'out_for_delivery', 'delivered', 'failed_delivery', 'returned_to_sender', 'cancelled')


def validate(data, partial=False):
    """Validate a shipment payload. partial=True (PATCH) checks only the fields sent."""
    validate_integer(data, 'id_Order', minimum=1, required=True, partial=partial)
    validate_integer(data, 'id_Warehouse', minimum=1, required=True, partial=partial)
    validate_string(data, 'carrier', max_length=80, partial=partial)
    validate_string(data, 'service_level', max_length=80, partial=partial)
    validate_string(data, 'tracking_number', max_length=100, partial=partial)
    if 'status' in data:
        validate_enum(data, 'status', STATUS_OPTIONS)
    validate_number(data, 'shipping_cost', minimum=0, partial=partial)
    validate_datetime(data, 'shipped_at', partial=partial)
    validate_datetime(data, 'estimated_delivery_at', partial=partial)
    validate_datetime(data, 'delivered_at', partial=partial)
    validate_string(data, 'notes', max_length=255, partial=partial)
