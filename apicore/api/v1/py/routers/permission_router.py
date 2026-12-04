"""Permission routes: wires `/permissions` to PermissionController."""
from controllers.permission_controller import PermissionController


def register_routes(router):
    router.add_crud_routes('/permissions', PermissionController, 'Permission')
