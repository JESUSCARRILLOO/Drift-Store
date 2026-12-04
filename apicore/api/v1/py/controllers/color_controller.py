"""Color controller: access rules of `Color`."""
from controllers.access_controller import RoleRestrictedController
from models.color import Color
from schemas import color_schema


class ColorController(RoleRestrictedController):
    MODEL_CLASS = Color
    SCHEMA = color_schema
    READ_ROLES = None
    WRITE_ROLES = ('Admin', 'God')
