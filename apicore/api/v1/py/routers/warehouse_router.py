"""Warehouse routes: wires `/warehouses` to WarehouseController."""
from controllers.warehouse_controller import WarehouseController


def register_routes(router):
    router.add_crud_routes('/warehouses', WarehouseController, 'Warehouse')
