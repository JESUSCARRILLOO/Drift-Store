"""Style controller: access rules of `Style`."""
from controllers.access_controller import RoleRestrictedController
from models.style import Style
from schemas import style_schema


class StyleController(RoleRestrictedController):
    MODEL_CLASS = Style
    SCHEMA = style_schema
    READ_ROLES = None
    WRITE_ROLES = ('Admin', 'God')
