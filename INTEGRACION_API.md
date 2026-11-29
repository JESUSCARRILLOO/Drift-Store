# Conectar Drift Store a la API Python

La web arranca en modo de demostración. Para probarla, sirve la carpeta `public/` por HTTP en `localhost`, crea una cuenta con datos ficticios y abre **Cuenta → Mis pedidos → Cargar pedido de prueba**. La recuperación muestra su enlace en la misma pestaña. Los datos de demostración se quedan en el navegador y se ignoran al activar la API.

## Activar la conexión

Sirve la API bajo el mismo origen que la web mediante un proxy o una regla de reescritura. Cuando las rutas estén disponibles, cambia `apiBase` en `public/js/store-api.js` de `""` a `"/api/store"`. Los nombres que siguen son rutas relativas a esa base. El adaptador envía JSON y utiliza la cookie de sesión del mismo origen. Los ID deben llegar como cadenas, los importes en pesos mexicanos y las fechas como ISO 8601 con zona horaria.

## Cuenta y recuperación

| Método y ruta | Envía el frontend | Respuesta esperada |
|---|---|---|
| `GET /auth/session` | Cookie de sesión | `200 { "user": { "firstName": "Ana" } }` o `401` |
| `POST /auth/login` | `{ "email": "...", "password": "..." }` | `200 { "user": { "firstName": "Ana" } }` y cookie. `401` con credenciales inválidas |
| `POST /auth/register` | `firstName`, `lastName`, `email`, `password`, `phone` y `shippingAddress` | `201 { "user": { "firstName": "Ana" } }` y cookie |
| `POST /auth/logout` | `{}` y cookie | `204` y revocación de la sesión |
| `POST /auth/password-reset-requests` | `{ "email": "..." }` | `204` tanto para correos registrados como para desconocidos |
| `POST /auth/password-resets` | `{ "token": "...", "password": "..." }` | `204` al cambiar la contraseña. `400` o `410` si el enlace es inválido, vencido o usado |

`shippingAddress` incluye `country` (MX), `state`, `municipality`, `locality`, `neighborhood`, `postalCode`, `street`, `exteriorNumber`, `interiorNumber` y `references`. El teléfono lleva `+52`. El registro necesita una sesión iniciada en la respuesta y un domicilio de envío disponible para el checkout. La API debe adaptar los datos a `User` y `Client` y usar el flujo existente para escribir los fragmentos de dirección. Acordar el mapeo de municipio y referencias, que el esquema documentado no tiene como columnas propias.

La API debe autenticar al cliente con la sesión y verificar el origen de las operaciones con escritura. En HTTPS, usa una cookie `Secure`, `HttpOnly` y `SameSite`, con alcance para estas rutas. Para recuperación, envía por correo un enlace del sitio con formato `account-recovery.html#token=TOKEN_CODIFICADO`. Limita el número de solicitudes, guarda el hash del token en `Password_Reset_Tokens`, verifica su vencimiento, consúmelo una sola vez y revoca las sesiones previas al cambiar la contraseña. [Guía de recuperación de OWASP](https://cheatsheetseries.owasp.org/cheatsheets/Forgot_Password_Cheat_Sheet.html)

## Mis pedidos, envíos y devoluciones

`GET /orders` devuelve `{ "orders": [pedido] }` con los pedidos del cliente autenticado. Este es un ejemplo de **pedido**.

```json
{
  "id": "41",
  "number": "DRIFT-00041",
  "createdAt": "2026-11-29T18:15:00Z",
  "status": "delivered",
  "total": 2199,
  "canRequestReturn": true,
  "items": [
    { "id": "305", "name": "Adidas Samba OG", "size": 26, "quantity": 2, "returnableQuantity": 1 }
  ],
  "shipments": [
    {
      "id": "18", "status": "delivered", "carrier": "Paquetería",
      "trackingNumber": "GUIA-0041", "trackingUrl": "https://ejemplo.invalid/GUIA-0041",
      "items": [{ "orderItemId": "305", "quantity": 2 }]
    }
  ],
  "returns": [
    {
      "id": "25", "number": "DEV-0025", "status": "requested",
      "items": [{ "orderItemId": "305", "quantity": 1 }]
    }
  ]
}
```

- Usa los códigos de estado de `Orders`, `Shipments` y `Returns`. Devuelve arreglos vacíos si todavía faltan envíos o devoluciones. El enlace de rastreo HTTPS y el detalle de artículos por paquete son opcionales.
- `canRequestReturn` aplica la política vigente del lado del servidor. `returnableQuantity` descuenta las unidades de solicitudes que siguen vigentes.
- `POST /orders/{orderId}/returns` recibe el encabezado `Idempotency-Key` y un cuerpo como `{ "reason": "Me quedó grande", "items": [{ "orderItemId": "305", "quantity": 1, "condition": "like_new" }] }`. La respuesta es `201 { "order": pedidoActualizado }`. Las condiciones que envía la web coinciden con el ENUM de `Return_Items.condition_status`.
- En esa operación, verifica que el pedido sea del cliente, que los artículos pertenezcan al pedido y que la cantidad y el plazo sean válidos incluso con solicitudes simultáneas. Crea `Returns` y `Return_Items` en una transacción y deduplica los reintentos por cliente y clave. La solicitud nace como `requested`. Usa `401` para sesión ausente, `404` para un pedido inaccesible y `409` o `422` cuando la devolución no proceda.
- La propiedad de los pedidos debe verificarse en Python. Las rutas `/api/store/orders` de este contrato son para clientes y pueden coexistir con las rutas administrativas de la API.

## Checkout con pedidos reales

`POST /checkout-sessions` recibe `Idempotency-Key`, la cookie y `{ "items": [{ "id": 1, "qty": 1, "size": 26 }] }`. Devuelve `200 { "url": "https://checkout.stripe.com/..." }`. Usa `401` si falta sesión y `422` si falta un domicilio válido. El catálogo de la web aún envía el ID de `public/js/products.js`. Mapea ese ID y la talla al producto vendible de MariaDB antes de cotizar.

El servidor debe resolver el domicilio desde la cuenta, calcular precios y validar existencias, y asociar una sesión de Stripe a un pedido pendiente en `Orders`, `Order_Items` y `Payments`. Conserva la clave para reutilizar la sesión en los reintentos. Tras el pago, redirige a `orders.html?pedido=41` con el ID del pedido. Confirma el pago mediante el webhook verificado de Stripe con procesamiento idempotente. El navegador solo muestra el estado que regresa la API. [Guía de Stripe Checkout](https://docs.stripe.com/checkout/fulfillment)

El formulario actual habilita el pago para compras superiores a $999 mientras está pendiente la tarifa de envío para compras de menor importe. En modo de prueba del frontend, el checkout usa el endpoint Stripe original y **Cargar pedido de prueba** crea un ejemplo independiente de cualquier cobro.
