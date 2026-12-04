"""AuditLog model: table definition of `Audit_Logs`.

Read-only through the API (ledger table). Generated from the real columns of Tienda_Sneakers. The API field names are the
database column names. Table names are case-sensitive in production.
"""
from models.base_model import BaseModel


class AuditLog(BaseModel):
    TABLE_NAME = 'Audit_Logs'
    ID_COLUMN = 'id_Audit'
    COLUMNS = (
        'id_User',
        'actor_username',
        'action',
        'entity_type',
        'entity_id',
        'old_values',
        'new_values',
        'ip_address',
        'user_agent',
    )
