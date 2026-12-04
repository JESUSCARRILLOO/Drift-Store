"""ShipmentItem controller: access rules of `Shipment_Items`."""
from controllers.access_controller import RoleRestrictedController
from models.shipment_item import ShipmentItem
from schemas import shipment_item_schema


class ShipmentItemController(RoleRestrictedController):
    MODEL_CLASS = ShipmentItem
    SCHEMA = shipment_item_schema
    READ_ROLES = ('Admin', 'God')
    WRITE_ROLES = ('Admin', 'God')
