"""Size routes: wires `/sizes` to SizeController."""
from controllers.size_controller import SizeController


def register_routes(router):
    router.add_crud_routes('/sizes', SizeController, 'Size', public_methods=('GET',))
