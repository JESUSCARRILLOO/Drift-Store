"""Role routes: wires `/roles` to RoleController."""
from controllers.role_controller import RoleController


def register_routes(router):
    router.add_crud_routes('/roles', RoleController, 'Role')
