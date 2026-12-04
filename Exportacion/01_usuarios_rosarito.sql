-- =====================================================================
-- 01_usuarios_rosarito.sql  —  Ejecutar en ROSARITO (192.168.56.1)
-- Cuándo: DESPUÉS de restaurar rosarito.sql y ANTES de restaurar tijuana.sql
--         (las tablas FEDERATED de Tijuana se conectan aquí al crearse).
-- Cómo:   mariadb -u root -p < 01_usuarios_rosarito.sql
--
-- Antes de ejecutar, reemplaza los marcadores CLAVE_... por tus propias
-- contraseñas (ver LEEME_RESTAURACION.md, paso 1).
-- Rosarito corre en Windows: los nombres de tabla van en minúscula.
-- =====================================================================

SET SESSION sql_log_bin = 0;

-- ---------------------------------------------------------------------
-- test_user: enlace de las 3 tablas FEDERATED de Tijuana.
-- Se crea dos veces: desde Tijuana (.102) y desde el Espejo (.103),
-- para que las FEDERATED sigan funcionando si el Espejo pasa a primario.
-- ---------------------------------------------------------------------
CREATE USER IF NOT EXISTS 'test_user'@'192.168.56.102' IDENTIFIED BY 'CLAVE_TEST_USER';
CREATE USER IF NOT EXISTS 'test_user'@'192.168.56.103' IDENTIFIED BY 'CLAVE_TEST_USER';

GRANT SELECT, INSERT, UPDATE, DELETE ON tienda_sneakers.address_local      TO 'test_user'@'192.168.56.102';
GRANT SELECT                         ON tienda_sneakers.brand_others       TO 'test_user'@'192.168.56.102';
GRANT SELECT, INSERT, UPDATE, DELETE ON test_db.employees_accounting       TO 'test_user'@'192.168.56.102';

GRANT SELECT, INSERT, UPDATE, DELETE ON tienda_sneakers.address_local      TO 'test_user'@'192.168.56.103';
GRANT SELECT                         ON tienda_sneakers.brand_others       TO 'test_user'@'192.168.56.103';
GRANT SELECT, INSERT, UPDATE, DELETE ON test_db.employees_accounting       TO 'test_user'@'192.168.56.103';

-- ---------------------------------------------------------------------
-- User_w: cuenta con la que el Coordinador Spider entra a Rosarito
-- (servidor nodo_rosarito).
-- Nota: en el proyecto original esta cuenta no tenía UPDATE y por eso
-- editar direcciones a través del Spider fallaba. Aquí ya se incluye.
-- ---------------------------------------------------------------------
CREATE USER IF NOT EXISTS 'User_w'@'192.168.56.101' IDENTIFIED BY 'CLAVE_USER_W';

GRANT SELECT, INSERT, UPDATE, DELETE ON tienda_sneakers.address_local TO 'User_w'@'192.168.56.101';
GRANT SELECT, INSERT, UPDATE, DELETE ON tienda_sneakers.brand_others  TO 'User_w'@'192.168.56.101';

FLUSH PRIVILEGES;
SET SESSION sql_log_bin = 1;

-- Comprobación (no muestra contraseñas):
SELECT GRANTEE, TABLE_SCHEMA, TABLE_NAME, PRIVILEGE_TYPE
FROM information_schema.TABLE_PRIVILEGES
WHERE GRANTEE LIKE '%test_user%' OR GRANTEE LIKE '%User_w%'
ORDER BY GRANTEE, TABLE_SCHEMA, TABLE_NAME;
