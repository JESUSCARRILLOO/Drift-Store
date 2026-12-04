"""OrderItem routes: wires `/order-items` to OrderItemController."""
from controllers.order_item_controller import OrderItemController


def register_routes(router):
    router.add_crud_routes('/order-items', OrderItemController, 'Order item')
