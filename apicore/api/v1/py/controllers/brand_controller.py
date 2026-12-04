"""Brand controller: access rules of `Brand`."""
from controllers.access_controller import RoleRestrictedController
from models.brand import Brand
from schemas import brand_schema


class BrandController(RoleRestrictedController):
    MODEL_CLASS = Brand
    SCHEMA = brand_schema
    READ_ROLES = None
    WRITE_ROLES = ('Admin', 'God')

    def prepare(self, data, record_id=None, partial=False):
        """Brand ids are chosen by the client on create (same id on every fragment)."""
        if record_id is None and not isinstance(data.get('id_Brand'), int):
            raise ValueError('id_Brand is required')
        return data
