"""Size input schema: field rules of `Size`.

Generated from the real columns. Validation only: no HTTP, no SQL.
"""
from schemas.base_schema import (
    validate_number,
)


def validate(data, partial=False):
    """Validate a size payload. partial=True (PATCH) checks only the fields sent."""
    validate_number(data, 'MX_Size', minimum=0, partial=partial)
    validate_number(data, 'FootLenghtCM', minimum=0, partial=partial)
