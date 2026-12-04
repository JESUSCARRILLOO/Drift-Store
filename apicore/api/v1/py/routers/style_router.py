"""Style routes: wires `/styles` to StyleController."""
from controllers.style_controller import StyleController


def register_routes(router):
    router.add_crud_routes('/styles', StyleController, 'Style', public_methods=('GET',))
