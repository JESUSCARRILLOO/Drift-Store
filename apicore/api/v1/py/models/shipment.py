"""Shipment model: table definition of `Shipments`.

Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class Shipment(BaseModel):
    TABLE_NAME = 'Shipments'
    ID_COLUMN = 'id_Shipment'
    COLUMNS = (
        'id_Order',
        'id_Warehouse',
        'carrier',
        'service_level',
        'tracking_number',
        'status',
        'shipping_cost',
        'shipped_at',
        'estimated_delivery_at',
        'delivered_at',
        'notes',
    )
