"""Client model: table definition of `Client`.

Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class Client(BaseModel):
    TABLE_NAME = 'Client'
    ID_COLUMN = 'id_Client'
    COLUMNS = (
        'Name',
        'Last_Name',
        'Phone_Number',
    )
