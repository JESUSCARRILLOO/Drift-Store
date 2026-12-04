"""OrderItem model: table definition of `Order_Items`.

Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class OrderItem(BaseModel):
    TABLE_NAME = 'Order_Items'
    ID_COLUMN = 'id_OrderItem'
    COLUMNS = (
        'id_Order',
        'id_Product',
        'id_Warehouse',
        'product_description_snapshot',
        'sku_snapshot',
        'unit_price',
        'quantity',
        'discount_amount',
    )
