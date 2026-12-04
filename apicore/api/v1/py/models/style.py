"""Style model: table definition of `Style`.

Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class Style(BaseModel):
    TABLE_NAME = 'Style'
    ID_COLUMN = 'id_Style'
    COLUMNS = (
        'Style',
    )
