"""ShoeType routes: wires `/shoe-types` to ShoeTypeController."""
from controllers.shoe_type_controller import ShoeTypeController


def register_routes(router):
    router.add_crud_routes('/shoe-types', ShoeTypeController, 'Shoe type', public_methods=('GET',))
