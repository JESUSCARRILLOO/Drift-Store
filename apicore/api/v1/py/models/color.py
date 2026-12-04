"""Color model: table definition of `Color`.

Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class Color(BaseModel):
    TABLE_NAME = 'Color'
    ID_COLUMN = 'id_Color'
    COLUMNS = (
        'Color_Name',
        'Color_Code',
    )
