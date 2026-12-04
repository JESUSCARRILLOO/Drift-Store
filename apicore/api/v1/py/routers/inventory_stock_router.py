"""InventoryStock routes: wires `/inventory-stock` to InventoryStockController."""
from controllers.inventory_stock_controller import InventoryStockController


def register_routes(router):
    router.add_crud_routes('/inventory-stock', InventoryStockController, 'Inventory stock', read_only=True)
