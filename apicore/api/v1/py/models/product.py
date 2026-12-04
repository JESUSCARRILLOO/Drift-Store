"""Product model: table definition of `Products`.

Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class Product(BaseModel):
    TABLE_NAME = 'Products'
    ID_COLUMN = 'id_Product'
    COLUMNS = (
        'id_Color',
        'id_Model',
        'id_Size',
        'id_Style',
        'id_Type',
        'Price',
        'Description',
    )
