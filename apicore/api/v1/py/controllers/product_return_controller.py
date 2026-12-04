"""ProductReturn controller: access rules of `Returns`."""
from controllers.access_controller import RoleRestrictedController
from models.product_return import ProductReturn
from schemas import product_return_schema


class ProductReturnController(RoleRestrictedController):
    MODEL_CLASS = ProductReturn
    SCHEMA = product_return_schema
    READ_ROLES = ('Admin', 'God')
    WRITE_ROLES = ('Admin', 'God')
