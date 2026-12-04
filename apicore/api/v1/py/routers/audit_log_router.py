"""AuditLog routes: wires `/audit-logs` to AuditLogController."""
from controllers.audit_log_controller import AuditLogController


def register_routes(router):
    router.add_crud_routes('/audit-logs', AuditLogController, 'Audit log', read_only=True)
