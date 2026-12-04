"""Product controller: access rules of `Products`."""
from controllers.access_controller import RoleRestrictedController
from models.product import Product
from schemas import product_schema


class ProductController(RoleRestrictedController):
    MODEL_CLASS = Product
    SCHEMA = product_schema
    READ_ROLES = None
    WRITE_ROLES = ('Admin', 'God')
