-- =====================================================================
-- 02_usuarios_tijuana.sql  —  Ejecutar en TIJUANA (192.168.56.102)
-- Cuándo: DESPUÉS de restaurar tijuana.sql (los GRANT EXECUTE necesitan
--         que los procedimientos ya existan).
-- Cómo:   sudo mariadb < 02_usuarios_tijuana.sql
--
-- Antes de ejecutar, reemplaza los marcadores CLAVE_... por tus propias
-- contraseñas (ver LEEME_RESTAURACION.md, paso 1).
-- sql_log_bin = 0 evita que las cuentas viajen por el binlog a Rosarito
-- o al Espejo, y que la contraseña quede escrita en el binlog.
-- =====================================================================

SET SESSION sql_log_bin = 0;

-- ---------------------------------------------------------------------
-- User_vb: administración y DEFINER de procedimientos, vistas, trigger
-- y eventos. El host debe ser '%' exactamente, porque así aparece en
-- los DEFINER del respaldo.
-- ---------------------------------------------------------------------
CREATE USER IF NOT EXISTS 'User_vb'@'%' IDENTIFIED BY 'CLAVE_USER_VB';
GRANT ALL PRIVILEGES ON *.* TO 'User_vb'@'%';

-- ---------------------------------------------------------------------
-- User_vb_M: el Coordinador Spider entra a Tijuana con esta cuenta
-- (servidor nodo_tijuana). Llega a través de MaxScale, que vive en la
-- misma máquina que el Spider, por eso el host es la .101.
-- ---------------------------------------------------------------------
CREATE USER IF NOT EXISTS 'User_vb_M'@'192.168.56.101' IDENTIFIED BY 'CLAVE_USER_VB_M';
GRANT SELECT, INSERT, UPDATE, DELETE ON Tienda_Sneakers.Address_General TO 'User_vb_M'@'192.168.56.101';
GRANT SELECT, INSERT, UPDATE, DELETE ON Tienda_Sneakers.Brand_Mexico    TO 'User_vb_M'@'192.168.56.101';

-- ---------------------------------------------------------------------
-- User_rep: Rosarito replica el catálogo desde Tijuana con esta cuenta.
-- ---------------------------------------------------------------------
CREATE USER IF NOT EXISTS 'User_rep'@'192.168.56.1' IDENTIFIED BY 'CLAVE_USER_REP';
GRANT REPLICATION SLAVE ON *.* TO 'User_rep'@'192.168.56.1';

-- ---------------------------------------------------------------------
-- repl_user: el Espejo replica desde Tijuana con esta cuenta.
-- ---------------------------------------------------------------------
CREATE USER IF NOT EXISTS 'repl_user'@'192.168.56.103' IDENTIFIED BY 'CLAVE_REPL_USER';
GRANT REPLICATION SLAVE ON *.* TO 'repl_user'@'192.168.56.103';

-- ---------------------------------------------------------------------
-- maxuser: monitor y servicio de MaxScale (failover y enrutamiento).
-- ---------------------------------------------------------------------
CREATE USER IF NOT EXISTS 'maxuser'@'192.168.56.101' IDENTIFIED BY 'CLAVE_MAXUSER';
GRANT REPLICA MONITOR, REPLICATION MASTER ADMIN, SUPER, READ_ONLY ADMIN,
      PROCESS, RELOAD, SHOW DATABASES ON *.* TO 'maxuser'@'192.168.56.101';
GRANT SELECT ON mysql.user          TO 'maxuser'@'192.168.56.101';
GRANT SELECT ON mysql.global_priv   TO 'maxuser'@'192.168.56.101';
GRANT SELECT ON mysql.db            TO 'maxuser'@'192.168.56.101';
GRANT SELECT ON mysql.tables_priv   TO 'maxuser'@'192.168.56.101';
GRANT SELECT ON mysql.columns_priv  TO 'maxuser'@'192.168.56.101';
GRANT SELECT ON mysql.procs_priv    TO 'maxuser'@'192.168.56.101';
GRANT SELECT ON mysql.proxies_priv  TO 'maxuser'@'192.168.56.101';
GRANT SELECT ON mysql.roles_mapping TO 'maxuser'@'192.168.56.101';

-- ---------------------------------------------------------------------
-- User_api: la API de la tienda, que entra a través de MaxScale (.101).
-- Solo datos (sin CREATE/ALTER/DROP) y como máximo 20 conexiones.
-- ---------------------------------------------------------------------
CREATE USER IF NOT EXISTS 'User_api'@'192.168.56.101' IDENTIFIED BY 'CLAVE_USER_API'
  WITH MAX_USER_CONNECTIONS 20;
GRANT SELECT, INSERT, UPDATE, DELETE ON Tienda_Sneakers.* TO 'User_api'@'192.168.56.101';
GRANT EXECUTE ON PROCEDURE Tienda_Sneakers.sp_reserve_inventory   TO 'User_api'@'192.168.56.101';
GRANT EXECUTE ON PROCEDURE Tienda_Sneakers.sp_confirm_reservation TO 'User_api'@'192.168.56.101';

FLUSH PRIVILEGES;
SET SESSION sql_log_bin = 1;

-- Comprobación (no muestra contraseñas):
SELECT User, Host FROM mysql.user
WHERE User IN ('User_vb','User_vb_M','User_rep','repl_user','maxuser','User_api')
ORDER BY User, Host;
