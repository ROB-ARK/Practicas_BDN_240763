USE db_test;

/* ============================================================================
   1. CREACIÓN DE USUARIOS REMOTOS
   ============================================================================ */
-- Cuentas de integrantes del equipo (Nexus Software)
CREATE USER IF NOT EXISTS 'hector_morales'@'%' IDENTIFIED BY '240763';
CREATE USER IF NOT EXISTS 'marco_ramirez'@'%' IDENTIFIED BY 'qwerty123';
CREATE USER IF NOT EXISTS 'yuliana_mendoza'@'%' IDENTIFIED BY '240808';
CREATE USER IF NOT EXISTS 'oscar_sampayo'@'%' IDENTIFIED BY '240428';
CREATE USER IF NOT EXISTS 'sharely_velazquez'@'%' IDENTIFIED BY '240639';
CREATE USER IF NOT EXISTS 'totis_soto'@'%' IDENTIFIED BY '240628';
CREATE USER IF NOT EXISTS 'common'@'%' IDENTIFIED BY 'common123';
CREATE USER IF NOT EXISTS 'not_registered'@'%' IDENTIFIED BY 'guest123';

-- Cuentas de aplicaciones
CREATE USER IF NOT EXISTS 'app_web'@'%' IDENTIFIED BY 'pw_app';
CREATE USER IF NOT EXISTS 'app_movil'@'%' IDENTIFIED BY 'pw_app';

/* ============================================================================
   2. CREACIÓN DE ROLES PARA LA PLATAFORMA E-COMMERCE (7 ROLES OFICIALES)
   ============================================================================ */
CREATE ROLE IF NOT EXISTS 'superadmin';
CREATE ROLE IF NOT EXISTS 'admin';
CREATE ROLE IF NOT EXISTS 'support';
CREATE ROLE IF NOT EXISTS 'seller';
CREATE ROLE IF NOT EXISTS 'buyer';
CREATE ROLE IF NOT EXISTS 'common_user';
CREATE ROLE IF NOT EXISTS 'user_not_registered';

/* ============================================================================
   3. ASIGNACIÓN DE PRIVILEGIOS A LOS ROLES
   ============================================================================ */
-- Permisos de SuperAdmin (Globales en el servidor)
GRANT ALL PRIVILEGES ON db_test.* TO 'superadmin' WITH GRANT OPTION;

-- Permisos de Admin (Gestión de productos, categorías, proveedores e inventario)
GRANT ALL PRIVILEGES ON db_test.* TO 'admin';

-- Permisos de Support (Auditoría, logs y lectura/actualización limitada)
GRANT SELECT ON db_test.tb_logs TO 'support';
GRANT SELECT, UPDATE ON db_test.tb_users TO 'support';

-- Permisos de Seller (Vendedores remotos: inserción y actualización de inventario)
GRANT SELECT, INSERT, UPDATE ON db_test.tb_products TO 'seller';

-- Permisos de Buyer (Compradores: catálogo y carritos)
GRANT SELECT ON db_test.tb_products TO 'buyer';

-- Permisos de Usuarios Comunes
GRANT SELECT ON db_test.tb_products TO 'common_user';

-- Permisos para Usuarios No Registrados (Visitantes)
GRANT SELECT ON db_test.tb_products TO 'user_not_registered';

/* ============================================================================
   4. ASIGNACIÓN DE ROLES A LOS USUARIOS DE CONEXIÓN
   ============================================================================ */
GRANT 'superadmin' TO 'hector_morales'@'%';
GRANT 'admin' TO 'marco_ramirez'@'%';
GRANT 'support' TO 'yuliana_mendoza'@'%';
GRANT 'seller' TO 'sharely_velazquez'@'%';
GRANT 'seller' TO 'oscar_sampayo'@'%';
GRANT 'buyer' TO 'totis_soto'@'%';
GRANT 'common_user' TO 'common'@'%';
GRANT 'user_not_registered' TO 'not_registered'@'%';

-- Roles para aplicaciones
GRANT 'user_not_registered' TO 'app_web'@'%';
GRANT 'user_not_registered' TO 'app_movil'@'%';

/* ============================================================================
   5. ACTIVACIÓN DE ROLES POR DEFECTO (SET DEFAULT ROLE)
   ============================================================================ */
SET DEFAULT ROLE 'superadmin' TO 'hector_morales'@'%';
SET DEFAULT ROLE 'admin' TO 'marco_ramirez'@'%';
SET DEFAULT ROLE 'support' TO 'yuliana_mendoza'@'%';
SET DEFAULT ROLE 'seller' TO 'sharely_velazquez'@'%';
SET DEFAULT ROLE 'seller' TO 'oscar_sampayo'@'%';
SET DEFAULT ROLE 'buyer' TO 'totis_soto'@'%';
SET DEFAULT ROLE 'common_user' TO 'common'@'%';
SET DEFAULT ROLE 'user_not_registered' TO 'not_registered'@'%';

SET DEFAULT ROLE 'user_not_registered' TO 'app_web'@'%';
SET DEFAULT ROLE 'user_not_registered' TO 'app_movil'@'%';

-- Aplicar cambios de privilegios
FLUSH PRIVILEGES;

/* ============================================================================
   6. VERIFICACIONES EN TERMINAL (MATRIZ LIMPIA Y CONSOLIDADA)
   ============================================================================ */
-- Ver usuarios remotos creados en el motor
SELECT user, host FROM mysql.user WHERE host = '%';

-- Ver matriz limpia de usuarios y roles asignados
SELECT 
    TO_USER AS 'Usuario',
    TO_HOST AS 'Host',
    GROUP_CONCAT(FROM_USER SEPARATOR ', ') AS 'Roles_Asignados'
FROM mysql.role_edges
GROUP BY TO_USER, TO_HOST
ORDER BY TO_USER;