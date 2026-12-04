"""Warehouse model: table definition of `Warehouses`.

Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class Warehouse(BaseModel):
    TABLE_NAME = 'Warehouses'
    ID_COLUMN = 'id_Warehouse'
    COLUMNS = (
        'code',
        'name',
        'city',
        'state',
        'address_line',
        'is_active',
        'priority',
    )
