"""ShipmentItem model: table definition of `Shipment_Items`.

Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class ShipmentItem(BaseModel):
    TABLE_NAME = 'Shipment_Items'
    ID_COLUMN = 'id_ShipmentItem'
    COLUMNS = (
        'id_Shipment',
        'id_OrderItem',
        'quantity',
    )
