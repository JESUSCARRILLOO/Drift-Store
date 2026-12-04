"""Shipment routes: wires `/shipments` to ShipmentController."""
from controllers.shipment_controller import ShipmentController


def register_routes(router):
    router.add_crud_routes('/shipments', ShipmentController, 'Shipment')
