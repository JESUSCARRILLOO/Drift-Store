"""InventoryReservation routes: wires `/inventory-reservations` to InventoryReservationController."""
from controllers.inventory_reservation_controller import InventoryReservationController


def register_routes(router):
    router.add_crud_routes('/inventory-reservations', InventoryReservationController, 'Inventory reservation', read_only=True)
