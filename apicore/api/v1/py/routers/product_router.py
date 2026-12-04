"""Product routes: wires `/products` to ProductController."""
from controllers.product_controller import ProductController


def register_routes(router):
    router.add_crud_routes('/products', ProductController, 'Product', public_methods=('GET',))
