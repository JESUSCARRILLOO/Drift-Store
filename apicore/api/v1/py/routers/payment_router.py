"""Payment routes: wires `/payments` to PaymentController."""
from controllers.payment_controller import PaymentController


def register_routes(router):
    router.add_crud_routes('/payments', PaymentController, 'Payment')
