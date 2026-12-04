"""InventoryMovement controller: access rules of `Inventory_Movements`."""
from controllers.access_controller import RoleRestrictedController
from models.inventory_movement import InventoryMovement


class InventoryMovementController(RoleRestrictedController):
    MODEL_CLASS = InventoryMovement
    READ_ROLES = ('Admin', 'God')
    WRITE_ROLES = ()  # never written through the API
