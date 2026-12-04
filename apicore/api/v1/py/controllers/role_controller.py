"""Role controller: access rules of `Roles`."""
from controllers.access_controller import RoleRestrictedController
from models.role import Role
from schemas import role_schema


class RoleController(RoleRestrictedController):
    MODEL_CLASS = Role
    SCHEMA = role_schema
    READ_ROLES = ('Admin', 'God')
    WRITE_ROLES = ('God',)
