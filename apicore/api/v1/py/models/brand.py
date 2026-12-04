"""Brand model: table definition of `Brand`.

Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class Brand(BaseModel):
    TABLE_NAME = 'Brand'
    ID_COLUMN = 'id_Brand'
    ID_AUTO = False  # the client supplies the id (same id on every fragment)
    COLUMNS = (
        'Brand_Name',
        'Country_Origin',
        'Active',
    )
