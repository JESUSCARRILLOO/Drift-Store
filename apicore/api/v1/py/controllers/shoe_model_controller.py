"""ShoeModel controller: access rules of `Model`."""
from controllers.access_controller import RoleRestrictedController
from models.shoe_model import ShoeModel
from schemas import shoe_model_schema


class ShoeModelController(RoleRestrictedController):
    MODEL_CLASS = ShoeModel
    SCHEMA = shoe_model_schema
    READ_ROLES = None
    WRITE_ROLES = ('Admin', 'God')
