"""Base model: generic CRUD data access shared by every entity.

Layer: models. Entity models only declare TABLE_NAME, ID_COLUMN and COLUMNS
(plus any query that is specific to that entity). It must never handle HTTP.
"""
from contextlib import closing

from mysql.connector import IntegrityError

from core.database import Database


class BaseModel:
    TABLE_NAME = None   # Table of the entity (set by subclasses)
    ID_COLUMN = 'Id'    # Primary key column (override if different)
    COLUMNS = ()        # Writable columns (whitelist, excludes the primary key)

    HIDDEN_COLUMNS = ()  # Columns never returned by get_all/get_by_id (e.g. passwords)

    # API field name -> database column name, only where they differ. The API keeps
    # speaking in its own field names (Username, Password, ...); SQL uses the real
    # columns and aliases them back, so controllers, schemas and clients never see
    # the database naming. Empty = the template behaviour (SELECT *).
    COLUMN_MAP = {}

    # True: the id is AUTO_INCREMENT and never written by the client. False: the client
    # supplies the id on create (e.g. fragmented tables where the id must be the same
    # on every server); it is still never changed by an update.
    ID_AUTO = True

    # Results of update()
    NOT_FOUND = 'not_found'
    UNCHANGED = 'unchanged'
    UPDATED = 'updated'

    def __init__(self):
        # One pooled connection per model instance (connections are not shared between threads)
        self.database = Database()
        self.db_conn = self.database.connect()

    def close(self):
        """Release the database connection."""
        self.database.close()

    def _db(self, name):
        """Database column behind an API field name."""
        return self.COLUMN_MAP.get(name, name)

    def _select_columns(self, columns=None):
        """Column list for a SELECT, aliased back to API field names.

        Without COLUMN_MAP it stays `*` (the template behaviour). With a map it lists
        the id plus every writable column, so columns the API does not model
        (e.g. password_hash is exposed only as `Password`, created_at not at all)
        never leak through SELECT *.
        """
        if columns is None:
            if not self.COLUMN_MAP:
                return '*'
            columns = (self.ID_COLUMN,) + tuple(self.COLUMNS)
        return ', '.join(f"`{self._db(c)}` AS `{c}`" for c in columns)

    @staticmethod
    def _integrity_message(error):
        """Client-safe message for an IntegrityError (1062 duplicate, 1451/1452 foreign key)."""
        return {
            1062: 'Record already exists',
            1451: 'Record is referenced by other records',
            1452: 'Referenced record does not exist',
        }.get(getattr(error, 'errno', None), 'Data violates a database constraint')

    def _cursor(self, dictionary=False):
        """Return a cursor context manager that always closes the cursor."""
        return closing(self.db_conn.cursor(dictionary=dictionary))

    def _filter(self, data, keep_id=False):
        """Return only the writable columns of `data` (primary key removed).

        Column names are interpolated into SQL, so unknown keys are rejected
        (raises ValueError) to prevent SQL injection through the JSON body.
        """
        # The primary key is auto-increment: never written by the client, so drop it
        # (keep_id: the client supplies it on create, see ID_AUTO)
        data = {k: v for k, v in data.items() if keep_id or k != self.ID_COLUMN}
        unknown = [k for k in data if k not in self.COLUMNS and not (keep_id and k == self.ID_COLUMN)]
        if unknown:
            raise ValueError('Unknown field(s): ' + ', '.join(unknown))
        if not data:
            raise ValueError('No data provided')
        return data

    def create(self, data):
        """Insert a record. Returns the new id."""
        data = self._filter(data, keep_id=not self.ID_AUTO)
        columns = ', '.join(f"`{self._db(k)}`" for k in data.keys())
        placeholders = ', '.join(['%s'] * len(data))
        try:
            with self._cursor(dictionary=True) as cur:
                cur.execute(
                    f"INSERT INTO `{self.TABLE_NAME}` ({columns}) VALUES ({placeholders})",
                    tuple(data.values())
                )
                record_id = cur.lastrowid if self.ID_AUTO else data[self.ID_COLUMN]
            self.db_conn.commit()
            return record_id
        except IntegrityError as error:
            self.db_conn.rollback()
            raise ValueError(self._integrity_message(error))

    def _public(self, row):
        """Remove HIDDEN_COLUMNS from a row (None passes through)."""
        if row is None:
            return None
        return {k: v for k, v in row.items() if k not in self.HIDDEN_COLUMNS}

    def get_all(self, page=None, size=None):
        """Return records of the table, optionally paginated (page starts at 1)."""
        sql = f"SELECT {self._select_columns()} FROM `{self.TABLE_NAME}`"
        params = ()
        if size:
            sql += ' LIMIT %s OFFSET %s'
            params = (size, (max(page or 1, 1) - 1) * size)
        with self._cursor(dictionary=True) as cur:
            cur.execute(sql, params)
            rows = cur.fetchall()
        return [self._public(row) for row in rows]

    def get_by_id(self, record_id):
        """Return one record, or None when it does not exist."""
        with self._cursor(dictionary=True) as cur:
            cur.execute(
                f"SELECT {self._select_columns()} FROM `{self.TABLE_NAME}` "
                f"WHERE `{self._db(self.ID_COLUMN)}` = %s",
                (record_id,)
            )
            row = cur.fetchone()
        return self._public(row)

    def update(self, record_id, data):
        """Update a record by id.

        Returns 'not_found' if the id does not exist, 'unchanged' if the sent
        values equal the stored ones, or 'updated' after writing the changes.
        """
        data = self._filter(data)
        columns = list(data.keys())
        try:
            with self._cursor(dictionary=True) as cur:
                # Read the current values (as a dict) of only the columns being modified
                cur.execute(
                    f"SELECT {self._select_columns(columns)} FROM `{self.TABLE_NAME}` "
                    f"WHERE `{self._db(self.ID_COLUMN)}` = %s",
                    (record_id,)
                )
                current = cur.fetchone()
                if current is None:
                    return self.NOT_FOUND
                if current == data:
                    return self.UNCHANGED

                set_clause = ', '.join(f"`{self._db(key)}` = %s" for key in columns)
                cur.execute(
                    f"UPDATE `{self.TABLE_NAME}` SET {set_clause} "
                    f"WHERE `{self._db(self.ID_COLUMN)}` = %s",
                    tuple(data.values()) + (record_id,)
                )
            self.db_conn.commit()
            return self.UPDATED
        except IntegrityError as error:
            self.db_conn.rollback()
            raise ValueError(self._integrity_message(error))

    def delete(self, record_id):
        """Delete a record by id. Returns True if a row was deleted, False if the id does not exist."""
        try:
            with self._cursor(dictionary=True) as cur:
                cur.execute(
                    f"DELETE FROM `{self.TABLE_NAME}` WHERE `{self._db(self.ID_COLUMN)}` = %s",
                    (record_id,)
                )
                deleted = cur.rowcount > 0
            self.db_conn.commit()
        except IntegrityError as error:
            self.db_conn.rollback()
            raise ValueError(self._integrity_message(error))
        return deleted
