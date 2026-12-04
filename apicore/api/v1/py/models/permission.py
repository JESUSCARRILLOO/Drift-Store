"""Permission model: table definition of `Permissions`.

Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class Permission(BaseModel):
    TABLE_NAME = 'Permissions'
    ID_COLUMN = 'id_Permission'
    COLUMNS = (
        'code',
        'module',
        'description',
    )
