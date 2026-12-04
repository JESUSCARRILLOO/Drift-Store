"""Brand input schema: field rules of `Brand`.

Generated from the real columns. Validation only: no HTTP, no SQL.
"""
from schemas.base_schema import (
    validate_boolean,
    validate_string,
)


def validate(data, partial=False):
    """Validate a brand payload. partial=True (PATCH) checks only the fields sent."""
    validate_string(data, 'Brand_Name', max_length=12, partial=partial)
    validate_string(data, 'Country_Origin', max_length=50, partial=partial)
    validate_boolean(data, 'Active', partial=partial)
