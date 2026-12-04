"""Color routes: wires `/colors` to ColorController."""
from controllers.color_controller import ColorController


def register_routes(router):
    router.add_crud_routes('/colors', ColorController, 'Color', public_methods=('GET',))
