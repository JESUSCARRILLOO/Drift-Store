"""ReturnItem routes: wires `/return-items` to ReturnItemController."""
from controllers.return_item_controller import ReturnItemController


def register_routes(router):
    router.add_crud_routes('/return-items', ReturnItemController, 'Return item')
