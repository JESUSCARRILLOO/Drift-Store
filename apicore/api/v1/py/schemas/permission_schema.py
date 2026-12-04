"""Permission input schema: field rules of `Permissions`.

Generated from the real columns. Validation only: no HTTP, no SQL.
"""
from schemas.base_schema import (
    validate_string,
)


def validate(data, partial=False):
    """Validate a permission payload. partial=True (PATCH) checks only the fields sent."""
    validate_string(data, 'code', max_length=100, required=True, partial=partial)
    validate_string(data, 'module', max_length=50, required=True, partial=partial)
    validate_string(data, 'description', max_length=255, partial=partial)
