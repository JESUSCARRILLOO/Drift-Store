"""ShoeType input schema: field rules of `Type`.

Generated from the real columns. Validation only: no HTTP, no SQL.
"""
from schemas.base_schema import (
    validate_string,
)


def validate(data, partial=False):
    """Validate a shoe type payload. partial=True (PATCH) checks only the fields sent."""
    validate_string(data, 'Type', max_length=15, partial=partial)
