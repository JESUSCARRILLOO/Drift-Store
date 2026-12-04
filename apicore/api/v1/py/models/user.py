"""User model: table definition and queries specific to `User`.

The API field names (Username, Password, ...) are mapped to the real columns of
the `User` table in Tienda_Sneakers (UserName, password_hash, ...) by COLUMN_MAP.
Production runs with lower_case_table_names=0: the table name is case-sensitive.
"""
from models.base_model import BaseModel


class User(BaseModel):
    TABLE_NAME = 'User'
    ID_COLUMN = 'UserId'
    COLUMNS = ('Username', 'Password', 'Email', 'Name', 'PaternalSurname', 'MaternalSurname',
               'UserStatus', 'UserRole')
    # API field -> database column (Email, Name and UserRole have the same name in both)
    COLUMN_MAP = {
        'UserId': 'id_User',
        'Username': 'UserName',
        'Password': 'password_hash',
        'PaternalSurname': 'Paternal_Surname',
        'MaternalSurname': 'Maternal_Surname',
        'UserStatus': 'status',
    }
    HIDDEN_COLUMNS = ('Password',)  # the alias of password_hash: never returned by the API

    def get_by_username(self, username):
        """Return the full row (including the password hash, for login) or None."""
        with self._cursor(dictionary=True) as cur:
            cur.execute(
                f"SELECT {self._select_columns()} FROM `{self.TABLE_NAME}` WHERE `UserName` = %s",
                (username,)
            )
            return cur.fetchone()

    def get_by_email(self, email):
        """Return the full row (including the password hash) or None."""
        with self._cursor(dictionary=True) as cur:
            cur.execute(
                f"SELECT {self._select_columns()} FROM `{self.TABLE_NAME}` WHERE `Email` = %s",
                (email,)
            )
            return cur.fetchone()

    def count_by_role(self, role):
        """Number of users holding `role` (used to protect the last God account)."""
        with self._cursor() as cur:
            cur.execute(f"SELECT COUNT(*) FROM `{self.TABLE_NAME}` WHERE `UserRole` = %s", (role,))
            return cur.fetchone()[0]
