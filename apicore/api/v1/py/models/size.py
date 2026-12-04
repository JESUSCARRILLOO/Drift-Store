"""Size model: table definition of `Size`.

Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class Size(BaseModel):
    TABLE_NAME = 'Size'
    ID_COLUMN = 'id_Size'
    COLUMNS = (
        'MX_Size',
        'FootLenghtCM',
    )
