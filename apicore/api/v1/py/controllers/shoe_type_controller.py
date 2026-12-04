"""ShoeType controller: access rules of `Type`."""
from controllers.access_controller import RoleRestrictedController
from models.shoe_type import ShoeType
from schemas import shoe_type_schema


class ShoeTypeController(RoleRestrictedController):
    MODEL_CLASS = ShoeType
    SCHEMA = shoe_type_schema
    READ_ROLES = None
    WRITE_ROLES = ('Admin', 'God')
