"""OrderStatusHistory controller: access rules of `Order_Status_History`."""
from controllers.access_controller import RoleRestrictedController
from models.order_status_history import OrderStatusHistory


class OrderStatusHistoryController(RoleRestrictedController):
    MODEL_CLASS = OrderStatusHistory
    READ_ROLES = ('Admin', 'God')
    WRITE_ROLES = ()  # never written through the API
