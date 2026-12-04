"""ShoeModel model: table definition of `Model`.

Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class ShoeModel(BaseModel):
    TABLE_NAME = 'Model'
    ID_COLUMN = 'id_Model'
    COLUMNS = (
        'Model_Name',
        'Model_Code',
        'Description',
        'ReleaseYear',
        'id_Brand',
    )
