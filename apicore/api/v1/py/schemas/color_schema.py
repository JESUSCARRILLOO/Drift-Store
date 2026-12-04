"""Color input schema: field rules of `Color`.

Generated from the real columns. Validation only: no HTTP, no SQL.
"""
from schemas.base_schema import (
    validate_string,
)


def validate(data, partial=False):
    """Validate a color payload. partial=True (PATCH) checks only the fields sent."""
    validate_string(data, 'Color_Name', max_length=10, partial=partial)
    validate_string(data, 'Color_Code', max_length=10, partial=partial)
