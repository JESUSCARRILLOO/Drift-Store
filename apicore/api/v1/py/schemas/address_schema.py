"""Address input schema: field rules of an address (Address_General + Address_Federated).

Validation only: no HTTP, no SQL.
"""
from schemas.base_schema import validate_integer, validate_string


def validate(data, partial=False):
    """Validate an address payload. partial=True (PATCH) checks only the fields sent."""
    validate_integer(data, 'id_Client', minimum=1, partial=partial)
    validate_string(data, 'City', max_length=100, required=True, partial=partial)
    validate_string(data, 'State', max_length=50, required=True, partial=partial)
    validate_string(data, 'Delivery_References', max_length=255, partial=partial)
    validate_string(data, 'House_Num', max_length=6, required=True, partial=partial)
    validate_string(data, 'Unit_Num', max_length=6, partial=partial)
    validate_string(data, 'Neighborhood', max_length=30, required=True, partial=partial)
    validate_string(data, 'Street', max_length=40, required=True, partial=partial)
    validate_string(data, 'Zipcode', max_length=15, required=True, partial=partial)
