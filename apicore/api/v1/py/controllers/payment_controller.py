"""Payment controller: access rules of `Payments`."""
from controllers.access_controller import RoleRestrictedController
from models.payment import Payment
from schemas import payment_schema


class PaymentController(RoleRestrictedController):
    MODEL_CLASS = Payment
    SCHEMA = payment_schema
    READ_ROLES = ('Admin', 'God')
    WRITE_ROLES = ('Admin', 'God')
