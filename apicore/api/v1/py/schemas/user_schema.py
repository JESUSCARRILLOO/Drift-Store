"""User input schema: field rules of the `User` entity.

Layer: schemas (cross-cutting). Validation only: no HTTP, no SQL. Business rules
(duplicated username or email, password hashing, role permissions) live in the controller.
"""
import re

from schemas.base_schema import validate_enum, validate_string

# Limits follow the database: Username fits User.UserName (50), Email is VARCHAR(255)
REQUIRED = {'Username': 16, 'Email': 255, 'Name': 45, 'PaternalSurname': 25}
OPTIONAL = {'MaternalSurname': 25}
STATUSES = ('Active', 'Inactive')
ROLES = ('God', 'Admin', 'User', 'Other')
# Deliberately simple: one @, no spaces, a dot in the domain. The real proof of an
# address is a confirmation email, not a regular expression.
EMAIL_PATTERN = re.compile(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')


def validate(data, partial=False):
    """Validate a user payload. partial=True (PATCH) checks only the fields sent."""
    for field, max_length in {**REQUIRED, **OPTIONAL}.items():
        validate_string(data, field, max_length=max_length,
                        required=field in REQUIRED, partial=partial)
    email = data.get('Email')
    if isinstance(email, str) and email and not EMAIL_PATTERN.match(email):
        raise ValueError('Email must be a valid email address')
    validate_enum(data, 'UserStatus', STATUSES, partial)
    if 'UserRole' in data:
        validate_enum(data, 'UserRole', ROLES)
