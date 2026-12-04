"""OrderStatusHistory routes: wires `/order-status-history` to OrderStatusHistoryController."""
from controllers.order_status_history_controller import OrderStatusHistoryController


def register_routes(router):
    router.add_crud_routes('/order-status-history', OrderStatusHistoryController, 'Order status history', read_only=True)
