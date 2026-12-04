"""InventoryMovement routes: wires `/inventory-movements` to InventoryMovementController."""
from controllers.inventory_movement_controller import InventoryMovementController


def register_routes(router):
    router.add_crud_routes('/inventory-movements', InventoryMovementController, 'Inventory movement', read_only=True)
