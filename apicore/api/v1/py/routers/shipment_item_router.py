"""ShipmentItem routes: wires `/shipment-items` to ShipmentItemController."""
from controllers.shipment_item_controller import ShipmentItemController


def register_routes(router):
    router.add_crud_routes('/shipment-items', ShipmentItemController, 'Shipment item')
