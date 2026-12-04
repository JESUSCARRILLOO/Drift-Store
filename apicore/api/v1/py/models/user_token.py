"""UserToken model: table definition and queries specific to `User_Token`.

A user may own many rows (one per device/session). Revoking a token means
deleting its row.
"""
from models.base_model import BaseModel


class UserToken(BaseModel):
    TABLE_NAME = 'User_Token'  # case-sensitive in production (lower_case_table_names=0)
    ID_COLUMN = 'TokenId'
    COLUMNS = ('UserId', 'TokenHash', 'TokenExpiration', 'TokenCreatedAt')
    # API field -> database column. All timestamps are UTC (the column defaults are too).
    COLUMN_MAP = {
        'TokenId': 'id_Session',
        'UserId': 'id_User',
        'TokenHash': 'token_hash',
        'TokenExpiration': 'expires_at',
        'TokenCreatedAt': 'created_at',
    }

    def _delete_where(self, column, value):
        """Delete rows matching `column` = `value`. Returns the number of deleted rows."""
        with self._cursor() as cur:
            cur.execute(
                f"DELETE FROM `{self.TABLE_NAME}` WHERE `{self._db(column)}` = %s", (value,)
            )
            deleted = cur.rowcount
        self.db_conn.commit()
        return deleted

    def get_user_state(self, token_hash):
        """Return (UserStatus, UserRole) of the owner of a valid token hash, or None.

        Returns None when the token does not exist or its `TokenExpiration` already
        passed, so a row edited to an earlier date stops authorizing requests.
        The role is read from the database on every request, so a role change
        applies immediately instead of waiting for the token to expire.
        """
        with self._cursor() as cur:
            cur.execute(
                f"SELECT u.`status`, u.`UserRole` FROM `{self.TABLE_NAME}` t "
                "JOIN `User` u ON u.`id_User` = t.`id_User` "
                "WHERE t.`token_hash` = %s AND t.`expires_at` > UTC_TIMESTAMP()",
                (token_hash,)
            )
            return cur.fetchone()

    def delete_by_hash(self, token_hash):
        """Revoke one token."""
        return self._delete_where('TokenHash', token_hash)

    def delete_expired(self):
        """Housekeeping: delete tokens whose expiration date passed. Returns rows deleted.

        Persistent tokens hold a far-future date (year 9999), so they survive this.
        """
        with self._cursor() as cur:
            cur.execute(f"DELETE FROM `{self.TABLE_NAME}` WHERE `expires_at` < UTC_TIMESTAMP()")
            deleted = cur.rowcount
        self.db_conn.commit()
        return deleted

    def delete_by_user(self, user_id):
        """Revoke every token of a user."""
        return self._delete_where('UserId', user_id)
