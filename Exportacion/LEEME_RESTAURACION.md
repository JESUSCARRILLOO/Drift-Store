# Cómo replicar la base distribuida de la Tienda de Sneakers

Este paquete tiene lo necesario para reconstruir los 4 nodos de MariaDB del proyecto: Tijuana (primario), Rosarito (réplica y fragmentos), el Espejo de Tijuana y el Coordinador Spider con MaxScale.

**No incluye ninguna contraseña real.** Cada contraseña aparece como un marcador `CLAVE_...` que tú reemplazas por la tuya (paso 1).

## Contenido

| Archivo | Va en | Qué es |
|---|---|---|
| `rosarito.sql` | Rosarito | Bases `tienda_sneakers_r` (copia del catálogo), `tienda_sneakers` (fragmentos) y `test_db` |
| `tijuana.sql` | Tijuana y Espejo | Bases `Tienda_Sneakers` y `test_db` con datos, procedimientos, trigger y eventos |
| `coordinador_servers.sql` | Coordinador | Servidores Spider `nodo_tijuana` y `nodo_rosarito` |
| `coordinador.sql` | Coordinador | Tablas SPIDER (`Brand`, `Spider_Address_General`, `Spider_Address_Local`) y la vista `V_Address` |
| `maxscale.cnf` | Coordinador | Configuración de MaxScale (monitor, failover y servicio en el puerto 4006) |
| `01_usuarios_rosarito.sql` | Rosarito | Cuentas `test_user` y `User_w` |
| `02_usuarios_tijuana.sql` | Tijuana | Cuentas `User_vb`, `User_vb_M`, `User_rep`, `repl_user`, `maxuser` y `User_api` |
| `03_usuarios_espejo.sql` | Espejo | Las mismas cuentas, adaptadas al Espejo |

`coordinador.sql` incluye también `Brand_old`, la versión anterior de `Brand`. No se usa; puedes borrarla.

## Red y versiones

Todo usa una red solo-anfitrión de VirtualBox `192.168.56.0/24` con estas IP **fijas**:

| Nodo | IP | Sistema y versión original |
|---|---|---|
| Rosarito | 192.168.56.1 | Windows (el anfitrión), MariaDB 12.3 |
| Coordinador Spider + MaxScale | 192.168.56.101 | Ubuntu Server, MariaDB 11.8 y MaxScale 24.02 |
| Tijuana | 192.168.56.102 | Linux Mint (VM), MariaDB 10.11 |
| Espejo de Tijuana | 192.168.56.103 | Linux Mint (VM), MariaDB 10.11 |

Configura el DHCP de la red solo-anfitrión para que reparta desde `.110`, así ninguna máquina recibe por DHCP una IP de servidor. Si usas otras IP, búscalas y reemplázalas en todos los archivos (`192.168.56.`).

---

## Paso 1. Elige tus contraseñas

Trabaja sobre una **copia** de esta carpeta. Ábrela en VS Code y usa **Reemplazar en archivos** (`Ctrl+Shift+H`): un reemplazo por marcador actualiza todos los archivos a la vez.

| Marcador | Cuenta | Dónde aparece |
|---|---|---|
| `CLAVE_TEST_USER` | `test_user` (Rosarito) | `01_usuarios_rosarito.sql` y las 3 tablas FEDERATED de `tijuana.sql` |
| `CLAVE_USER_W` | `User_w` (Rosarito) | `01_usuarios_rosarito.sql` y `coordinador_servers.sql` |
| `CLAVE_USER_VB` | `User_vb` (Tijuana y Espejo) | `02_…` y `03_…` |
| `CLAVE_USER_VB_M` | `User_vb_M` (Tijuana y Espejo) | `02_…`, `03_…` y `coordinador_servers.sql` |
| `CLAVE_USER_REP` | `User_rep` (Tijuana) | `02_…` y el `CHANGE MASTER` de Rosarito (paso 4) |
| `CLAVE_REPL_USER` | `repl_user` (Tijuana y Espejo) | `02_…`, `03_…`, `maxscale.cnf` y el `CHANGE MASTER` del Espejo (paso 5) |
| `CLAVE_MAXUSER` | `maxuser` (Tijuana y Espejo) | `02_…`, `03_…` y `maxscale.cnf` (2 veces) |
| `CLAVE_USER_API` | `User_api` (Tijuana y Espejo) | `02_…`, `03_…` y el `.env` de la API |

Recomendaciones:

- Usa contraseñas largas y **sin comillas simples ni `@`**: rompen las cadenas `CONNECTION` de las FEDERATED.
- Al terminar, busca `CLAVE_` en la carpeta: no debe quedar ninguno.
- Las copias con contraseñas son secretas: no las subas a un repositorio y bórralas cuando termines.

---

## Paso 2. Rosarito (Windows)

**Configuración** (`C:\Program Files\MariaDB <versión>\data\my.ini`, sección `[mysqld]`), y después reinicia el servicio de MariaDB:

```ini
server_id=2
relay-log = mysql-relay-bin
replicate-rewrite-db=Tienda_Sneakers->tienda_sneakers_r
replicate-rewrite-db=tienda_sneakers->tienda_sneakers_r
replicate-do-table=tienda_sneakers_r.brand
replicate-do-table=tienda_sneakers_r.color
replicate-do-table=tienda_sneakers_r.model
replicate-do-table=tienda_sneakers_r.products
replicate-do-table=tienda_sneakers_r.size
replicate-do-table=tienda_sneakers_r.style
replicate-do-table=tienda_sneakers_r.type
```

No pongas `read_only`: Rosarito recibe escrituras de las FEDERATED y del Spider.

**Restauración** (PowerShell):

```powershell
Get-Content -Raw rosarito.sql | mariadb -u root -p
Get-Content -Raw 01_usuarios_rosarito.sql | mariadb -u root -p
```

(En CMD también sirve `mariadb -u root -p < rosarito.sql`.)

---

## Paso 3. Tijuana (VM Linux)

**Configuración** en `/etc/mysql/mariadb.conf.d/`:

`99-replicacion.cnf`
```ini
[mysqld]
server_id = 1
log-bin
log-basename = tijuana
binlog_format = ROW
bind_address = 0.0.0.0
```

`99-eventos.cnf`
```ini
[mysqld]
event_scheduler = ON
```

`70-practica-d1-primario.cnf`
```ini
[mysqld]
gtid_strict_mode = ON
rpl_semi_sync_master_enabled = ON
rpl_semi_sync_master_wait_point = AFTER_SYNC
rpl_semi_sync_master_timeout = 2000
# Si Tijuana vuelve como réplica del Espejo tras un failover, no debe reescribir en Rosarito:
replicate_ignore_table = Tienda_Sneakers.Address_Federated,Tienda_Sneakers.Brand_Others_R,test_db.Employees_Acounting_Federated
```

```bash
sudo systemctl restart mariadb
```

**Motor FEDERATED** (una sola vez):

```bash
sudo mariadb -e "INSTALL SONAME 'ha_federatedx';"
```

**Restauración.** Rosarito ya debe estar lista (paso 2), porque las tablas FEDERATED se conectan a ella al crearse. El binlog se apaga durante la carga para que empiece limpio:

```bash
sudo mariadb -e "RESET MASTER;"     # solo en una instalación nueva
sudo mariadb --init-command="SET sql_log_bin=0" < tijuana.sql
sudo mariadb < 02_usuarios_tijuana.sql
```

Anota la posición del binlog para Rosarito:

```bash
sudo mariadb -e "SHOW MASTER STATUS;"
```

---

## Paso 4. Réplica de Rosarito

En Rosarito, con el archivo y la posición que dio Tijuana:

```sql
CHANGE MASTER TO
  MASTER_HOST = '192.168.56.102',
  MASTER_USER = 'User_rep',
  MASTER_PASSWORD = 'CLAVE_USER_REP',
  MASTER_LOG_FILE = 'tijuana-bin.000001',   -- el de SHOW MASTER STATUS
  MASTER_LOG_POS = 4;                       -- el de SHOW MASTER STATUS
START SLAVE;
SHOW SLAVE STATUS\G
```

Debe dar `Slave_IO_Running: Yes` y `Slave_SQL_Running: Yes`.

Para no dejar la contraseña en el historial, escribe la sentencia sin el `;` final; cuando el cliente muestre `->`, teclea la contraseña a mano.

---

## Paso 5. Espejo de Tijuana (VM Linux)

Lo más rápido es **clonar la VM de Tijuana** ya configurada. Antes de conectar la red del clon, cámbiale la IP a `.103`, porque nace con la misma IP que Tijuana. También puedes instalarla desde cero con MariaDB 10.11.

**Configuración.** Crea `/etc/mysql/mariadb.conf.d/99z-practica-d2-replica.cnf`. El nombre `99z-` hace que se lea después de `99-replicacion.cnf`:

```ini
[mysqld]
server_id = 11
log_bin = /var/log/mysql/bin
log_bin_index = /var/log/mysql/bin.index
relay_log = /var/log/mysql/relay
relay_log_index = /var/log/mysql/relay.index
gtid_strict_mode = ON
rpl_semi_sync_slave_enabled = ON
read_only = ON
log_slave_updates = ON
event_scheduler = OFF
replicate_ignore_table = Tienda_Sneakers.Address_Federated,Tienda_Sneakers.Brand_Others_R,test_db.Employees_Acounting_Federated
```

Si clonaste Tijuana, borra en el clon `70-practica-d1-primario.cnf` o quítale las líneas `rpl_semi_sync_master_*`.

```bash
sudo mkdir -p /var/log/mysql && sudo chown -R mysql:mysql /var/log/mysql && sudo chmod 750 /var/log/mysql
sudo systemctl restart mariadb
```

**Datos y cuentas.**

- **Si lo clonaste** después del paso 3, ya tiene los datos y las cuentas de Tijuana. Solo ejecuta `03_usuarios_espejo.sql`, que agrega `repl_user@.102`.
- **Si lo instalaste desde cero**, repite antes la instalación del motor FEDERATED y carga `tijuana.sql` igual que en Tijuana, con `--init-command="SET sql_log_bin=0"`.

```bash
sudo mariadb --init-command="SET sql_log_bin=0" < tijuana.sql    # solo si NO es clon
sudo mariadb < 03_usuarios_espejo.sql
```

**Iniciar la réplica por GTID.** En Tijuana consulta `SELECT @@gtid_binlog_pos;` (si está vacío, usa `''`). Después, en el Espejo:

```sql
SET SESSION sql_log_bin = 0;
RESET MASTER;
SET GLOBAL gtid_binlog_state = '<gtid_binlog_pos de Tijuana>';  -- omítelo si está vacío
SET GLOBAL gtid_slave_pos    = '<gtid_binlog_pos de Tijuana>';
CHANGE MASTER TO
  MASTER_HOST = '192.168.56.102',
  MASTER_USER = 'repl_user',
  MASTER_PASSWORD = 'CLAVE_REPL_USER',
  MASTER_USE_GTID = slave_pos;
START SLAVE;
SET SESSION sql_log_bin = 1;
SHOW SLAVE STATUS\G
```

Comprueba `Yes`/`Yes` y `Using_Gtid: Slave_Pos`. En Tijuana, `SHOW STATUS LIKE 'Rpl_semi_sync_master_clients';` debe dar `1`.

**Regla de oro:** en el Espejo nunca escribas con el binlog encendido. Usa siempre `SET SESSION sql_log_bin = 0` primero.

---

## Paso 6. Coordinador Spider + MaxScale (Ubuntu Server)

**MariaDB y Spider:**

```bash
sudo apt install mariadb-server mariadb-plugin-spider
sudo mariadb -e "INSTALL SONAME 'ha_spider';"   # si no quedó cargado con el paquete
```

En el Coordinador, MariaDB solo necesita escuchar en `127.0.0.1` (el valor por defecto).

**MaxScale:** instala MaxScale 24.02 desde el repositorio de MariaDB y copia la configuración:

```bash
sudo cp maxscale.cnf /etc/maxscale.cnf
sudo chown root:maxscale /etc/maxscale.cnf && sudo chmod 640 /etc/maxscale.cnf
sudo grep -c CLAVE_ /etc/maxscale.cnf      # debe dar 0
sudo systemctl restart maxscale
maxctrl list servers                        # Tijuana: Master; Espejo: Slave
```

**Servidores y tablas Spider**, en este orden. El servidor `nodo_tijuana` apunta a MaxScale (`.101:4006`), así que MaxScale debe estar funcionando:

```bash
sudo mariadb < coordinador_servers.sql
sudo mariadb < coordinador.sql
```

**Prueba:**

```bash
sudo mariadb -e "SELECT COUNT(*) FROM Tienda_Sneakers.V_Address; SELECT * FROM Tienda_Sneakers.Brand;"
```

---

## Paso 7. API

La API se conecta a MaxScale, no directo a Tijuana. En su `.env`:

```
DB_HOST=192.168.56.101
DB_PORT=4006
DB_USER=User_api
DB_PASSWORD=<tu CLAVE_USER_API>
DB_NAME=Tienda_Sneakers
```

Genera también un `JWT_SECRET` propio con `python generate_jwt_secret.py`. No reutilices el del proyecto original.

Las cuentas de la tienda que trae el respaldo (tabla `User`) tienen contraseñas cifradas que no conoces. Registra una cuenta nueva desde la tienda. Para hacerla administradora, cambia su rol en la tabla `User` desde Tijuana.
