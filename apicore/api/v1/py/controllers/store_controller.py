"""Store controller: the Drift Store web contract (/api/store, see INTEGRACION_API.md).

Layer: controllers. Customer-facing and separate from the admin CRUD:
- The session travels in an HttpOnly cookie (same origin as the web); its value
  is a normal API token, stored hashed in User_Token and checked by decode_token.
- Every query is limited to the caller's own User/Client (ownership rule).
- Writes check the Origin header, so another site cannot post on the user's behalf.
- Payment is SIMULATED (no Stripe yet): the order is stored as paid.
"""
import hashlib
import logging
import re
from decimal import Decimal
from http.cookies import SimpleCookie
from urllib.parse import urlparse

from mysql.connector import Error as MySQLError

from controllers.auth_controller import AuthController, _DUMMY_HASH
from controllers.base_controller import BaseController
from core.exceptions import AppError, ForbiddenError, UnauthorizedError
from core.security import hash_password, verify_password
from core.settings import settings
from models.address import Address
from models.store import DuplicateError, OutOfStockError, StoreModel
from services.token_service import decode_token, generate_token, revoke_token

log = logging.getLogger(__name__)

COOKIE_NAME = 'drift_session'
COOKIE_PATH = '/api/store'
EMAIL_RE = re.compile(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
PHONE_RE = re.compile(r'^\+52\d{10}$')
ZIP_RE = re.compile(r'^\d{5}$')
KEY_RE = re.compile(r'^[A-Za-z0-9-]{8,64}$')
FREE_SHIPPING_FROM = Decimal('999')   # the web enables payment only above $999
MAX_LINES, MAX_QTY = 20, 10


def _text(data, field, max_length, required=True):
    value = data.get(field)
    if value is None:
        value = ''
    if not isinstance(value, str):
        raise ValueError(f'{field} must be a string')
    value = value.strip()
    if required and not value:
        raise ValueError(f'{field} is required')
    if len(value) > max_length:
        raise ValueError(f'{field} must be {max_length} chars max')
    return value


def _number(value):
    """Shoe size as it is shown (26 instead of 26.0)."""
    if value is None:
        return None
    number = float(value)
    return int(number) if number.is_integer() else number


class StoreController(BaseController):
    MODEL_CLASS = StoreModel
    limiter = AuthController.limiter   # same failed-login counter as /auth/login
    headers = None
    client_ip = None

    # --- helpers ---------------------------------------------------------------

    def _header(self, name):
        return (self.headers.get(name) if self.headers is not None else None) or ''

    def _cookie_token(self):
        cookie = SimpleCookie()
        try:
            cookie.load(self._header('Cookie'))
        except Exception:
            return None
        morsel = cookie.get(COOKIE_NAME)
        return morsel.value if morsel and morsel.value else None

    def _set_cookie(self, token):
        value = (f'{COOKIE_NAME}={token}; Path={COOKIE_PATH}; HttpOnly; SameSite=Lax; '
                 f'Max-Age={settings.TOKEN_LIFETIME_MINUTES * 60}')
        # Funnel serves HTTPS: there the cookie must travel only over TLS
        secure = settings.COOKIE_SECURE or settings.is_public_host(self._header('Host'))
        return value + ('; Secure' if secure else '')

    @staticmethod
    def _clear_cookie():
        return f'{COOKIE_NAME}=; Path={COOKIE_PATH}; HttpOnly; SameSite=Lax; Max-Age=0'

    def check_origin(self):
        """Reject writes whose Origin is another site (CSRF). No Origin = not a browser form."""
        origin = self._header('Origin')
        if origin and urlparse(origin).netloc != self._header('Host'):
            raise ForbiddenError('Origin not allowed')

    def current_user(self, required=True):
        """User row of the session cookie, or None / 401."""
        token = self._cookie_token()
        if token:
            try:
                payload = decode_token(token)
                user = self.model.get_user(payload['sub'])
                if user and user['status'] == 'Active':
                    return user
            except UnauthorizedError:
                pass
        if required:
            raise UnauthorizedError('Session required')
        return None

    @staticmethod
    def public_user(user):
        return {'firstName': user['Name'] or ''}

    def _start_session(self, user_id, role):
        token, _payload = generate_token(user_id, role, settings.TOKEN_LIFETIME_MINUTES,
                                         settings.TOKEN_MIN_REMAINING_MINUTES)
        return self._set_cookie(token)

    # --- account ---------------------------------------------------------------

    def session(self):
        return self.public_user(self.current_user())

    def login(self, data):
        self.check_origin()
        email = _text(data, 'email', 255).lower()
        password = data.get('password')
        if not isinstance(password, str) or not password:
            raise ValueError('password is required')
        self.limiter.check(email)
        user = self.model.get_user_by_email(email)
        if user is None or user['status'] != 'Active' or not verify_password(password, user['password_hash']):
            if user is None:
                verify_password(password, _DUMMY_HASH)   # same response time
            self.limiter.fail(email)
            raise UnauthorizedError('Invalid credentials')
        self.limiter.reset(email)
        cookie = self._start_session(user['id_User'], user['UserRole'])
        self.model.touch_login(user['id_User'])
        return self.public_user(user), cookie

    def register(self, data):
        """User + Client in Tijuana, then the address in its two halves (Tijuana + Rosarito)."""
        self.check_origin()
        first = _text(data, 'firstName', 45)
        last = _text(data, 'lastName', 50)
        email = _text(data, 'email', 255).lower()
        if not EMAIL_RE.match(email):
            raise ValueError('email is not valid')
        password = data.get('password')
        if not isinstance(password, str) or not 8 <= len(password) <= 128:
            raise ValueError('password must have 8 to 128 characters')
        phone = _text(data, 'phone', 20)
        if not PHONE_RE.match(phone):
            raise ValueError('phone must be +52 and 10 digits')
        address = data.get('shippingAddress')
        if not isinstance(address, dict):
            raise ValueError('shippingAddress is required')
        state = _text(address, 'state', 50)
        municipality = _text(address, 'municipality', 100)
        locality = _text(address, 'locality', 100)
        neighborhood = _text(address, 'neighborhood', 30)
        postal_code = _text(address, 'postalCode', 15)
        if not ZIP_RE.match(postal_code):
            raise ValueError('postalCode must have 5 digits')
        street = _text(address, 'street', 40)
        exterior = _text(address, 'exteriorNumber', 6)
        interior = _text(address, 'interiorNumber', 6, required=False)
        references = _text(address, 'references', 255, required=False)
        # City (100) keeps locality and municipality when both fit
        city = municipality
        if locality and locality.lower() != municipality.lower() and len(locality) + len(municipality) + 2 <= 100:
            city = f'{locality}, {municipality}'

        if self.model.get_user_by_email(email):
            raise AppError('Email already registered', 409)
        username = email if len(email) <= 50 else email[:41] + '~' + hashlib.sha256(email.encode()).hexdigest()[:8]
        surnames = last.split()
        try:
            user_id, client_id = self.model.create_customer(
                {'Name': first, 'Last_Name': last, 'Phone_Number': phone},
                {'UserName': username, 'password_hash': hash_password(password), 'Email': email,
                 'Name': first, 'Paternal_Surname': surnames[0][:25],
                 'Maternal_Surname': ' '.join(surnames[1:])[:25] or None})
        except DuplicateError:
            raise AppError('Email already registered', 409)

        addresses = None
        try:
            addresses = Address()
            addresses.create({'id_Client': client_id, 'City': city, 'State': state,
                              'House_Num': exterior, 'Unit_Num': interior or None,
                              'Neighborhood': neighborhood, 'Street': street, 'Zipcode': postal_code,
                              'Delivery_References': references or None})
        except Exception:
            log.exception('Store register: address failed, removing user %s', user_id)
            try:
                self.model.delete_customer(user_id, client_id)
            except Exception:
                log.exception('Store register: could not remove user %s / client %s', user_id, client_id)
            raise AppError('Address could not be saved, try again later', 503)
        finally:
            if addresses is not None:
                addresses.close()
        cookie = self._start_session(user_id, 'User')
        return {'firstName': first}, cookie

    def logout(self):
        self.check_origin()
        token = self._cookie_token()
        if token:
            revoke_token(token)
        return self._clear_cookie()

    # --- orders ----------------------------------------------------------------

    def orders(self):
        user = self.current_user()
        orders, items, shipments, shipment_items, returns, return_items = \
            self.model.orders_of_user(user['id_User'])
        by_order = {o['id_Order']: {
            'id': str(o['id_Order']), 'number': o['order_number'],
            'createdAt': o['placed_at'].isoformat() + 'Z' if o['placed_at'] else None,
            'status': o['status'], 'total': float(o['total_amount']),
            'canRequestReturn': False,   # returns are not offered yet (alcance B)
            'items': [], 'shipments': [], 'returns': []} for o in orders}
        for item in items:
            by_order[item['id_Order']]['items'].append({
                'id': str(item['id_OrderItem']), 'name': item['name'], 'size': _number(item['size']),
                'quantity': item['quantity'], 'returnableQuantity': 0})
        packages = {}
        for shipment in shipments:
            record = {'id': str(shipment['id_Shipment']), 'status': shipment['status'],
                      'carrier': shipment['carrier'], 'trackingNumber': shipment['tracking_number'], 'items': []}
            packages[shipment['id_Shipment']] = record
            by_order[shipment['id_Order']]['shipments'].append(record)
        for line in shipment_items:
            packages[line['id_Shipment']]['items'].append(
                {'orderItemId': str(line['id_OrderItem']), 'quantity': line['quantity']})
        requests = {}
        for record in returns:
            entry = {'id': str(record['id_Return']), 'number': record['return_number'],
                     'status': record['status'], 'items': []}
            requests[record['id_Return']] = entry
            by_order[record['id_Order']]['returns'].append(entry)
        for line in return_items:
            requests[line['id_Return']]['items'].append(
                {'orderItemId': str(line['id_OrderItem']), 'quantity': line['quantity']})
        return [by_order[o['id_Order']] for o in orders]

    def checkout(self, data):
        """Create a PAID order with a simulated payment. Returns the page to open."""
        self.check_origin()
        user = self.current_user()
        key = self._header('Idempotency-Key')
        if not KEY_RE.match(key):
            raise ValueError('Idempotency-Key header is required')
        scoped_key = f"web:{user['id_User']}:{key}"
        existing = self.model.order_id_by_key(user['id_User'], scoped_key)
        if existing:
            return self._order_url(existing)

        raw_items = data.get('items')
        if not isinstance(raw_items, list) or not 1 <= len(raw_items) <= MAX_LINES:
            raise ValueError(f'items must have 1 to {MAX_LINES} lines')
        wanted = {}
        for item in raw_items:
            if not isinstance(item, dict):
                raise ValueError('Invalid item')
            web_id, qty, size = item.get('id'), item.get('qty'), item.get('size')
            if isinstance(web_id, str) and web_id.isdigit():
                web_id = int(web_id)
            if isinstance(web_id, bool) or not isinstance(web_id, int):
                raise ValueError('Invalid product id')
            if isinstance(qty, bool) or not isinstance(qty, int) or not 1 <= qty <= MAX_QTY:
                raise ValueError(f'qty must be 1 to {MAX_QTY}')
            try:
                size = float(size)
            except (TypeError, ValueError):
                raise ValueError('Invalid size')
            wanted[(web_id, size)] = wanted.get((web_id, size), 0) + qty
        catalog = self.model.catalog_lookup(list(wanted))
        lines, subtotal = [], Decimal('0')
        for (web_id, size), qty in wanted.items():
            row = catalog.get((web_id, size))
            if row is None:
                raise ValueError('A product or size is not available')
            price = Decimal(row['Price'])
            subtotal += price * qty
            warehouse = self.model.warehouse_for(row['id_Product'])
            if warehouse is None:
                raise AppError(f"Sin existencias: {row['name']} talla {_number(size)}", 409)
            lines.append({'id_Product': row['id_Product'], 'id_Warehouse': warehouse, 'name': row['name'],
                          'sku': f'DS{web_id:02d}-{_number(size)}', 'unit_price': price, 'quantity': qty})
        if subtotal <= FREE_SHIPPING_FROM:
            raise AppError('Shipping for orders of $999 or less is not available yet', 422)
        if not user['id_Client']:
            raise AppError('A shipping address is required', 422)
        address = self.model.latest_address(user['id_Client'])
        if not address:
            raise AppError('A shipping address is required', 422)
        address_id, references = address
        try:
            order_id = self.model.create_paid_order(user['id_User'], user['id_Client'], address_id,
                                                    scoped_key, lines, subtotal, references)
        except OutOfStockError as error:
            raise AppError(f'Sin existencias suficientes: {error.name}', 409)
        except DuplicateError:
            order_id = self.model.order_id_by_key(user['id_User'], scoped_key)
            if not order_id:
                raise
        except MySQLError as error:
            # The address trigger signals 45000 when the address is missing or incomplete
            if getattr(error, 'sqlstate', None) == '45000':
                raise AppError('A valid shipping address is required', 422)
            raise
        return self._order_url(order_id)

    @staticmethod
    def _order_url(order_id):
        return {'url': f'/orders.html?pedido={order_id}'}

    def not_available(self):
        raise AppError('Not available yet', 501)
