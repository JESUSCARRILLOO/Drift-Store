"""Role model: table definition of `Roles`.

Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class Role(BaseModel):
    TABLE_NAME = 'Roles'
    ID_COLUMN = 'id_Role'
    COLUMNS = (
        'code',
        'name',
        'description',
        'is_system',
    )
