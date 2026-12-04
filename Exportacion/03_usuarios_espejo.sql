-- =====================================================================
-- 03_usuarios_espejo.sql  —  Ejecutar en el ESPEJO DE TIJUANA (192.168.56.103)
-- Cuándo: DESPUÉS de restaurar tijuana.sql en el Espejo y ANTES de
--         arrancar la réplica.
-- Cómo:   sudo mariadb < 03_usuarios_espejo.sql
--
-- Usa las MISMAS contraseñas que en Tijuana: si el Espejo pasa a ser
-- primario, el Spider, MaxScale y la API entran con las mismas cuentas.
--
-- MUY IMPORTANTE: en el Espejo nada se escribe con el binlog encendido.
-- Una escritura local crea un GTID propio (0-11-...) que rompe la réplica
-- con gtid_strict_mode y estorba a MaxScale.
-- =====================================================================

SET SESSION sql_log_bin = 0;

CREATE USER IF NOT EXISTS 'User_vb'@'%' IDENTIFIED BY 'CLAVE_USER_VB';
GRANT ALL PRIVILEGES ON *.* TO 'User_vb'@'%';

CREATE USER IF NOT EXISTS 'User_vb_M'@'192.168.56.101' IDENTIFIED BY 'CLAVE_USER_VB_M';
GRANT SELECT, INSERT, UPDATE, DELETE ON Tienda_Sneakers.Address_General TO 'User_vb_M'@'192.168.56.101';
GRANT SELECT, INSERT, UPDATE, DELETE ON Tienda_Sneakers.Brand_Mexico    TO 'User_vb_M'@'192.168.56.101';

-- repl_user desde Tijuana (.102): cuando Tijuana vuelve tras una caída,
-- MaxScale la reincorpora como réplica del Espejo (auto_rejoin) con esta cuenta.
CREATE USER IF NOT EXISTS 'repl_user'@'192.168.56.102' IDENTIFIED BY 'CLAVE_REPL_USER';
GRANT REPLICATION SLAVE ON *.* TO 'repl_user'@'192.168.56.102';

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

CREATE USER IF NOT EXISTS 'User_api'@'192.168.56.101' IDENTIFIED BY 'CLAVE_USER_API'
  WITH MAX_USER_CONNECTIONS 20;
GRANT SELECT, INSERT, UPDATE, DELETE ON Tienda_Sneakers.* TO 'User_api'@'192.168.56.101';
GRANT EXECUTE ON PROCEDURE Tienda_Sneakers.sp_reserve_inventory   TO 'User_api'@'192.168.56.101';
GRANT EXECUTE ON PROCEDURE Tienda_Sneakers.sp_confirm_reservation TO 'User_api'@'192.168.56.101';

FLUSH PRIVILEGES;

-- Debe seguir en 0 al terminar; si sale 1, la sesión se reconectó.
SELECT @@session.sql_log_bin AS sql_log_bin_debe_ser_0;

SELECT User, Host FROM mysql.user
WHERE User IN ('User_vb','User_vb_M','repl_user','maxuser','User_api')
ORDER BY User, Host;
