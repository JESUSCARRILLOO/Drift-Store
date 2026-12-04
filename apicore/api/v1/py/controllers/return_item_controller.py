"""ReturnItem controller: access rules of `Return_Items`."""
from controllers.access_controller import RoleRestrictedController
from models.return_item import ReturnItem
from schemas import return_item_schema


class ReturnItemController(RoleRestrictedController):
    MODEL_CLASS = ReturnItem
    SCHEMA = return_item_schema
    READ_ROLES = ('Admin', 'God')
    WRITE_ROLES = ('Admin', 'God')
