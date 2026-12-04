"""Store routes: the Drift Store web contract under /api/store (cookie session).

All routes are public for AuthMiddleware (no Bearer token): StoreController
reads and validates its own session cookie.
"""
from controllers.store_controller import StoreController
from core.http import Response
from core.router import json_object

BASE = '/api/store'


def register_routes(router):
    def add(method, path, handler):
        router.add_route(method, BASE + path, StoreController, handler, public=True)

    def body_of(body):
        return json_object(body) if body and body.strip() else {}

    add('GET', '/auth/session', lambda c, p, body: (200, {'user': c.session()}))

    def login(c, p, body):
        user, cookie = c.login(body_of(body))
        return Response(200, {'user': user}, {'Set-Cookie': cookie})

    def register(c, p, body):
        user, cookie = c.register(body_of(body))
        return Response(201, {'user': user}, {'Set-Cookie': cookie})

    def logout(c, p, body):
        return Response(204, None, {'Set-Cookie': c.logout()})

    add('POST', '/auth/login', login)
    add('POST', '/auth/register', register)
    add('POST', '/auth/logout', logout)
    # Password recovery is postponed (no mail server yet): the web shows its generic error
    add('POST', '/auth/password-reset-requests', lambda c, p, body: c.not_available())
    add('POST', '/auth/password-resets', lambda c, p, body: c.not_available())

    add('GET', '/orders', lambda c, p, body: (200, {'orders': c.orders()}))
    add('POST', '/checkout-sessions', lambda c, p, body: (200, c.checkout(body_of(body))))
