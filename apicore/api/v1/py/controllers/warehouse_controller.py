"""Warehouse controller: access rules of `Warehouses`."""
from controllers.access_controller import RoleRestrictedController
from models.warehouse import Warehouse
from schemas import warehouse_schema


class WarehouseController(RoleRestrictedController):
    MODEL_CLASS = Warehouse
    SCHEMA = warehouse_schema
    READ_ROLES = ('Admin', 'God')
    WRITE_ROLES = ('Admin', 'God')
