"""Order controller: access rules of `Orders`."""
from controllers.access_controller import RoleRestrictedController
from models.order import Order
from schemas import order_schema


class OrderController(RoleRestrictedController):
    MODEL_CLASS = Order
    SCHEMA = order_schema
    READ_ROLES = ('Admin', 'God')
    WRITE_ROLES = ('Admin', 'God')

    SNAPSHOT_FIELDS = ('shipping_city', 'shipping_exterior_number', 'shipping_neighborhood', 'shipping_postal_code', 'shipping_recipient_name', 'shipping_recipient_phone', 'shipping_state', 'shipping_street')

    def prepare(self, data, record_id=None, partial=False):
        """An order needs a shipping address: an id_Address (the database trigger copies
        it into the order) or the full snapshot sent by the client."""
        if record_id is None and not data.get('id_Address'):
            missing = [f for f in self.SNAPSHOT_FIELDS if not data.get(f)]
            if missing:
                raise ValueError('Send id_Address or the shipping fields: ' + ', '.join(missing))
        return data
