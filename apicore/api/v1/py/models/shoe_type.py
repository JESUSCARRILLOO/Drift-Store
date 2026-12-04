"""ShoeType model: table definition of `Type`.

Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class ShoeType(BaseModel):
    TABLE_NAME = 'Type'
    ID_COLUMN = 'id_Type'
    COLUMNS = (
        'Type',
    )
