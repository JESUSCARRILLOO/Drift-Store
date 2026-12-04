"""Warehouse input schema: field rules of `Warehouses`.

Generated from the real columns. Validation only: no HTTP, no SQL.
"""
from schemas.base_schema import (
    validate_boolean,
    validate_integer,
    validate_string,
)


def validate(data, partial=False):
    """Validate a warehouse payload. partial=True (PATCH) checks only the fields sent."""
    validate_string(data, 'code', max_length=30, required=True, partial=partial)
    validate_string(data, 'name', max_length=100, required=True, partial=partial)
    validate_string(data, 'city', max_length=100, required=True, partial=partial)
    validate_string(data, 'state', max_length=100, required=True, partial=partial)
    validate_string(data, 'address_line', max_length=255, partial=partial)
    validate_boolean(data, 'is_active', partial=partial)
    validate_integer(data, 'priority', minimum=0, partial=partial)
