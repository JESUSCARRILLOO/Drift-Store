"""Client routes: wires `/clients` to ClientController."""
from controllers.client_controller import ClientController


def register_routes(router):
    router.add_crud_routes('/clients', ClientController, 'Client')
