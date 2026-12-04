"""ShoeModel routes: wires `/shoe-models` to ShoeModelController."""
from controllers.shoe_model_controller import ShoeModelController


def register_routes(router):
    router.add_crud_routes('/shoe-models', ShoeModelController, 'Shoe model', public_methods=('GET',))
