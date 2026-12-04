"""Permission controller: access rules of `Permissions`."""
from controllers.access_controller import RoleRestrictedController
from models.permission import Permission
from schemas import permission_schema


class PermissionController(RoleRestrictedController):
    MODEL_CLASS = Permission
    SCHEMA = permission_schema
    READ_ROLES = ('Admin', 'God')
    WRITE_ROLES = ('God',)
