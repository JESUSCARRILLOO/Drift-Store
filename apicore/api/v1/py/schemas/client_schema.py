"""Client input schema: field rules of `Client`.

Generated from the real columns. Validation only: no HTTP, no SQL.
"""
from schemas.base_schema import (
    validate_string,
)


def validate(data, partial=False):
    """Validate a client payload. partial=True (PATCH) checks only the fields sent."""
    validate_string(data, 'Name', max_length=50, required=True, partial=partial)
    validate_string(data, 'Last_Name', max_length=50, required=True, partial=partial)
    validate_string(data, 'Phone_Number', max_length=20, partial=partial)
