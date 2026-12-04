"""OrderItem controller: access rules of `Order_Items`."""
from controllers.access_controller import RoleRestrictedController
from models.order_item import OrderItem
from schemas import order_item_schema


class OrderItemController(RoleRestrictedController):
    MODEL_CLASS = OrderItem
    SCHEMA = order_item_schema
    READ_ROLES = ('Admin', 'God')
    WRITE_ROLES = ('Admin', 'God')
