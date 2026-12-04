"""Order routes: wires `/orders` to OrderController."""
from controllers.order_controller import OrderController


def register_routes(router):
    router.add_crud_routes('/orders', OrderController, 'Order')
