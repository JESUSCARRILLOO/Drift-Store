"""Product input schema: field rules of `Products`.

Generated from the real columns. Validation only: no HTTP, no SQL.
"""
from schemas.base_schema import (
    validate_integer,
    validate_number,
    validate_text,
)


def validate(data, partial=False):
    """Validate a product payload. partial=True (PATCH) checks only the fields sent."""
    validate_integer(data, 'id_Color', minimum=1, partial=partial)
    validate_integer(data, 'id_Model', minimum=1, partial=partial)
    validate_integer(data, 'id_Size', minimum=1, partial=partial)
    validate_integer(data, 'id_Style', minimum=1, partial=partial)
    validate_integer(data, 'id_Type', minimum=1, partial=partial)
    validate_number(data, 'Price', minimum=0, required=True, partial=partial)
    validate_text(data, 'Description', partial=partial)
