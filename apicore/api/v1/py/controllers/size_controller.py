"""Size controller: access rules of `Size`."""
from controllers.access_controller import RoleRestrictedController
from models.size import Size
from schemas import size_schema


class SizeController(RoleRestrictedController):
    MODEL_CLASS = Size
    SCHEMA = size_schema
    READ_ROLES = None
    WRITE_ROLES = ('Admin', 'God')
