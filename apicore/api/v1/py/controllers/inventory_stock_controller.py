"""InventoryStock controller: access rules of `Inventory_Stock`."""
from controllers.access_controller import RoleRestrictedController
from models.inventory_stock import InventoryStock


class InventoryStockController(RoleRestrictedController):
    MODEL_CLASS = InventoryStock
    READ_ROLES = ('Admin', 'God')
    WRITE_ROLES = ()  # never written through the API
