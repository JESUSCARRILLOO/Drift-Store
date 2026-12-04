"""Role input schema: field rules of `Roles`.

Generated from the real columns. Validation only: no HTTP, no SQL.
"""
from schemas.base_schema import (
    validate_boolean,
    validate_string,
)


def validate(data, partial=False):
    """Validate a role payload. partial=True (PATCH) checks only the fields sent."""
    validate_string(data, 'code', max_length=50, required=True, partial=partial)
    validate_string(data, 'name', max_length=100, required=True, partial=partial)
    validate_string(data, 'description', max_length=255, partial=partial)
    validate_boolean(data, 'is_system', partial=partial)
