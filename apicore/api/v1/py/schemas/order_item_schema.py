"""OrderItem input schema: field rules of `Order_Items`.

Generated from the real columns. Validation only: no HTTP, no SQL.
"""
from schemas.base_schema import (
    validate_integer,
    validate_number,
    validate_string,
)


def validate(data, partial=False):
    """Validate a order item payload. partial=True (PATCH) checks only the fields sent."""
    validate_integer(data, 'id_Order', minimum=1, required=True, partial=partial)
    validate_integer(data, 'id_Product', minimum=1, required=True, partial=partial)
    validate_integer(data, 'id_Warehouse', minimum=1, partial=partial)
    validate_string(data, 'product_description_snapshot', max_length=500, required=True, partial=partial)
    validate_string(data, 'sku_snapshot', max_length=100, partial=partial)
    validate_number(data, 'unit_price', minimum=0, required=True, partial=partial)
    validate_integer(data, 'quantity', minimum=0, required=True, partial=partial)
    validate_number(data, 'discount_amount', minimum=0, partial=partial)
