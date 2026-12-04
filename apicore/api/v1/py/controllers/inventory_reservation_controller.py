"""InventoryReservation controller: access rules of `Inventory_Reservations`."""
from controllers.access_controller import RoleRestrictedController
from models.inventory_reservation import InventoryReservation


class InventoryReservationController(RoleRestrictedController):
    MODEL_CLASS = InventoryReservation
    READ_ROLES = ('Admin', 'God')
    WRITE_ROLES = ()  # never written through the API
