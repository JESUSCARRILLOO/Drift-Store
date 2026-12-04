"""Client controller: access rules of `Client`."""
from controllers.access_controller import RoleRestrictedController
from models.client import Client
from schemas import client_schema


class ClientController(RoleRestrictedController):
    MODEL_CLASS = Client
    SCHEMA = client_schema
    READ_ROLES = ('Admin', 'God')
    WRITE_ROLES = ('Admin', 'God')
