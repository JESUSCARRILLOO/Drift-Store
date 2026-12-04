# Drift Store: tienda de sneakers sobre una base de datos distribuida

Proyecto de Bases de Datos Distribuidas. Es una tienda en línea de sneakers cuyo backend en Python usa una base MariaDB repartida en 4 nodos: un primario, una réplica con fragmentos, un espejo con conmutación automática y un coordinador Spider con MaxScale.

## Contenido de esta rama

Esta rama agrega dos carpetas al repositorio:

```text
├── apicore/        ← La aplicación completa: API en Python + tienda web
└── Exportacion/    ← La base de datos de los 4 nodos, lista para restaurar
```

**¿Por dónde empiezo?**

- Para **levantar la base de datos**, ve a [`Exportacion/LEEME_RESTAURACION.md`](Exportacion/LEEME_RESTAURACION.md).
- Para **correr la API y la tienda**, consulta la sección "Cómo arrancar la tienda" al final de este archivo.

---

## `Exportacion/`: la base de datos distribuida

Contiene los respaldos de cada nodo, sin contraseñas reales, y la guía para reconstruirlos.

| Archivo | Nodo | Qué contiene |
|---|---|---|
| `LEEME_RESTAURACION.md` | Todos | **Guía paso a paso**: red, configuración de cada nodo, orden de restauración y réplicas |
| `rosarito.sql` | Rosarito (192.168.56.1) | Copia replicada del catálogo y la mitad de cada dirección (fragmentación vertical) |
| `tijuana.sql` | Tijuana (192.168.56.102) y Espejo (.103) | Base principal: tablas, datos de prueba, procedimientos, trigger, eventos y tablas FEDERATED |
| `coordinador_servers.sql` | Coordinador (192.168.56.101) | Servidores Spider `nodo_tijuana` y `nodo_rosarito` |
| `coordinador.sql` | Coordinador | Tablas SPIDER (`Brand` particionada por país, direcciones) y la vista `V_Address` |
| `maxscale.cnf` | Coordinador | Configuración de MaxScale: monitor, failover automático y servicio en el puerto 4006 |
| `01_usuarios_rosarito.sql` | Rosarito | Cuentas `test_user` y `User_w` |
| `02_usuarios_tijuana.sql` | Tijuana | Cuentas de administración, Spider, réplicas, MaxScale y API |
| `03_usuarios_espejo.sql` | Espejo | Las mismas cuentas, adaptadas al Espejo |

Las contraseñas aparecen como marcadores `CLAVE_...`. Quien restaure el proyecto elige las suyas; el paso 1 de la guía explica cómo hacerlo.

### Arquitectura en breve

| Nodo | Papel |
|---|---|
| **Tijuana** | Primario: aquí se escribe todo. Replica el catálogo a Rosarito y todo al Espejo |
| **Rosarito** | Réplica del catálogo y almacén de la mitad de cada dirección y de las marcas extranjeras |
| **Espejo de Tijuana** | Réplica completa y semisíncrona (GTID); toma el lugar de Tijuana si se cae |
| **Coordinador** | Spider reúne los fragmentos; MaxScale vigila Tijuana y el Espejo y hace el failover |

La API nunca se conecta directo a Tijuana: entra por MaxScale (`192.168.56.101:4006`). Así sigue funcionando aunque el primario cambie.

---

## `apicore/`: la API y la tienda

### `apicore/api/v1/py/`: API en Python

Sigue una arquitectura por capas: cada petición pasa por middlewares, router, controlador y modelo.

| Carpeta o archivo | Qué hace |
|---|---|
| `main.py` | Punto de arranque: `python main.py` |
| `server.py` | Servidor HTTP: recibe peticiones y sirve los archivos de `frontend/` |
| `core/` | Piezas base: configuración (`settings.py`), conexión a MariaDB, router, seguridad, límite de peticiones |
| `middlewares/` | CORS, manejo de errores, registro de peticiones y autenticación con token |
| `routers/` | Qué ruta va a qué controlador. **`store_router.py`** contiene las rutas de la tienda (`/api/store/...`) |
| `controllers/` | Lógica de cada recurso. **`store_controller.py`** maneja registro, inicio de sesión, checkout y "Mis pedidos" |
| `models/` | Consultas SQL a cada tabla. **`store.py`** crea el pedido completo en una transacción |
| `schemas/` | Validación de datos de entrada (tipos, longitudes, campos obligatorios) |
| `services/` | Emisión y verificación de tokens JWT |
| `utils/` | Manejo de fechas y zonas horarias |
| `tests/unit/` | Pruebas unitarias |
| `.env.example` | Plantilla de configuración: cópiala como `.env` y llena `DB_PASSWORD` y `JWT_SECRET` |
| `generate_jwt_secret.py` | Genera un `JWT_SECRET` aleatorio |
| `requirements.txt` | Dependencias (`mysql-connector-python`) |
| `README.md` | Documentación técnica detallada de la API |

---

## Cómo arrancar la tienda

1. Restaura la base siguiendo `Exportacion/LEEME_RESTAURACION.md`.
2. Configura y arranca la API:
   ```bash
   cd apicore/api/v1/py
   python -m venv venv
   venv\Scripts\activate            # en Linux/macOS: source venv/bin/activate
   pip install -r requirements.txt
   copy .env.example .env           # en Linux/macOS: cp .env.example .env
   python generate_jwt_secret.py    # copia el resultado a JWT_SECRET en .env
   # pon en DB_PASSWORD la contraseña que elegiste para User_api
   python main.py
   ```
3. Abre `http://localhost:8000` en el navegador. La API sirve la tienda y atiende `/api/store` en el mismo origen.

**Nunca subas tu `.env` al repositorio.** El `.gitignore` de `apicore/` ya lo excluye.
