"""Address routes: wires `/addresses` to AddressController."""
from controllers.address_controller import AddressController


def register_routes(router):
    router.add_crud_routes('/addresses', AddressController, 'Address')
