"""AuditLog controller: access rules of `Audit_Logs`."""
from controllers.access_controller import RoleRestrictedController
from models.audit_log import AuditLog


class AuditLogController(RoleRestrictedController):
    MODEL_CLASS = AuditLog
    READ_ROLES = ('Admin', 'God')
    WRITE_ROLES = ()  # never written through the API
