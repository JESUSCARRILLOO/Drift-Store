"""Shipment controller: access rules of `Shipments`."""
from controllers.access_controller import RoleRestrictedController
from models.shipment import Shipment
from schemas import shipment_schema


class ShipmentController(RoleRestrictedController):
    MODEL_CLASS = Shipment
    SCHEMA = shipment_schema
    READ_ROLES = ('Admin', 'God')
    WRITE_ROLES = ('Admin', 'God')
