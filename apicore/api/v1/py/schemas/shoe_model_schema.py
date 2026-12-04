"""ShoeModel input schema: field rules of `Model`.

Generated from the real columns. Validation only: no HTTP, no SQL.
"""
from schemas.base_schema import (
    validate_integer,
    validate_string,
    validate_year,
)


def validate(data, partial=False):
    """Validate a shoe model payload. partial=True (PATCH) checks only the fields sent."""
    validate_string(data, 'Model_Name', max_length=15, required=True, partial=partial)
    validate_string(data, 'Model_Code', max_length=5, partial=partial)
    validate_string(data, 'Description', max_length=255, partial=partial)
    validate_year(data, 'ReleaseYear', partial=partial)
    validate_integer(data, 'id_Brand', minimum=1, partial=partial)
