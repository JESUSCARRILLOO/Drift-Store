"""Address controller: access rules of the two-server address entity."""
from controllers.access_controller import RoleRestrictedController
from models.address import Address
from schemas import address_schema


class AddressController(RoleRestrictedController):
    MODEL_CLASS = Address
    SCHEMA = address_schema
    READ_ROLES = ('Admin', 'God')
    WRITE_ROLES = ('Admin', 'God')
