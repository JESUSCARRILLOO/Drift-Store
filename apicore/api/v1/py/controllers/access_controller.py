"""Role-restricted controller: who may read and who may write an entity.

Layer: controllers. Entity controllers set READ_ROLES / WRITE_ROLES; the roles come
from the token payload, which token_service refreshes from the database on every
request (a role change applies immediately).

READ_ROLES  = None        -> any caller the route lets in (a public route stays public)
READ_ROLES  = ('Admin',...) -> only those roles
WRITE_ROLES = ()           -> nobody (ledger tables the API never writes)
"""
from controllers.base_controller import BaseController
from core.exceptions import ForbiddenError


class RoleRestrictedController(BaseController):
    READ_ROLES = None
    WRITE_ROLES = ('Admin', 'God')

    def _require(self, roles):
        """Raise ForbiddenError unless the caller's role is in `roles` (None = anyone)."""
        if roles is None:
            return
        role = (self.auth_user or {}).get('role')
        if role not in roles:
            raise ForbiddenError('You are not allowed to do this')

    def get_all(self, page=None, size=None):
        self._require(self.READ_ROLES)
        return super().get_all(page, size)

    def get_by_id(self, record_id):
        self._require(self.READ_ROLES)
        return super().get_by_id(record_id)

    def create(self, data):
        self._require(self.WRITE_ROLES)
        return super().create(data)

    def _write(self, record_id, data, partial):
        self._require(self.WRITE_ROLES)
        return super()._write(record_id, data, partial)

    def delete(self, record_id):
        self._require(self.WRITE_ROLES)
        return super().delete(record_id)
