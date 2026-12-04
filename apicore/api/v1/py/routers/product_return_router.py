"""ProductReturn routes: wires `/returns` to ProductReturnController."""
from controllers.product_return_controller import ProductReturnController


def register_routes(router):
    router.add_crud_routes('/returns', ProductReturnController, 'Return')
