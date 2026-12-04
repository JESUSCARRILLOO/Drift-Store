"""Brand routes: wires `/brands` to BrandController."""
from controllers.brand_controller import BrandController


def register_routes(router):
    router.add_crud_routes('/brands', BrandController, 'Brand', public_methods=('GET',))
