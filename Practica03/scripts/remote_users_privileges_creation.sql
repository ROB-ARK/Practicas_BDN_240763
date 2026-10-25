USE db_test2;

/* ============================================================================
   1. CREACIÓN DE USUARIOS REMOTOS
   ============================================================================ */
CREATE USER IF NOT EXISTS 'hector.morales'@'%' IDENTIFIED BY '240763';
CREATE USER IF NOT EXISTS 'marco.ramirez'@'%' IDENTIFIED BY 'qwerty123';
CREATE USER IF NOT EXISTS 'yuliana.mendoza'@'%' IDENTIFIED BY '240808';
CREATE USER IF NOT EXISTS 'oscar.sampayo'@'%' IDENTIFIED BY '240428';

-- Usuarios de aplicaciones con contraseñas actualizadas (Paso 5)
CREATE USER IF NOT EXISTS 'app_web'@'%' IDENTIFIED BY 'Web123';
CREATE USER IF NOT EXISTS 'app_movil'@'%' IDENTIFIED BY 'Mobile890';

/* ============================================================================
   2. CREACIÓN DE ROLES PARA LA PLATAFORMA DE E-COMMERCE
   ============================================================================ */
CREATE ROLE IF NOT EXISTS 'superadmin';
CREATE ROLE IF NOT EXISTS 'admin';
CREATE ROLE IF NOT EXISTS 'seller';
CREATE ROLE IF NOT EXISTS 'buyer';
CREATE ROLE IF NOT EXISTS 'common_user';
CREATE ROLE IF NOT EXISTS 'user_not_registered';
CREATE ROLE IF NOT EXISTS 'support';

/* ============================================================================
   3. ASIGNACIÓN DE PRIVILEGIOS A LOS ROLES
   ============================================================================ */
-- Permisos totales de SuperAdmin para hector.morales en todo el servidor
GRANT ALL PRIVILEGES ON *.* TO 'superadmin' WITH GRANT OPTION;

-- Permisos completos para el rol Admin en la base de datos db_test2
GRANT ALL PRIVILEGES ON db_test2.* TO 'admin';

-- Permisos limitados para el rol Support en db_test2
GRANT SELECT, INSERT, UPDATE ON db_test2.tb_users TO 'support';

-- Permisos para el rol Buyer (Comprador)
GRANT SELECT ON db_test2.tb_products TO 'buyer';
GRANT SELECT ON db_test2.tbc_categorias TO 'buyer';
GRANT SELECT, INSERT, UPDATE ON db_test2.tb_people TO 'buyer';
GRANT SELECT, INSERT, UPDATE ON db_test2.tb_user_addresses TO 'buyer';
GRANT SELECT, INSERT, UPDATE, DELETE ON db_test2.tb_carts TO 'buyer';
GRANT SELECT, INSERT, UPDATE, DELETE ON db_test2.tbd_cart_items TO 'buyer';
GRANT SELECT, INSERT, UPDATE ON db_test2.tb_buyer_orders TO 'buyer';
GRANT SELECT, INSERT, UPDATE ON db_test2.tbd_order_items TO 'buyer';

-- Permisos de inserción para el rol User Not Registered (Paso 4)
GRANT INSERT ON db_test2.tb_users TO 'user_not_registered';
GRANT INSERT ON db_test2.tb_people TO 'user_not_registered';

/* ============================================================================
   4. ASIGNACIÓN DE ROLES A LOS USUARIOS DE CONEXIÓN
   ============================================================================ */
GRANT 'superadmin' TO 'hector.morales'@'%';
GRANT 'admin' TO 'marco.ramirez'@'%';
GRANT 'support' TO 'yuliana.mendoza'@'%';

-- Asignación del rol por defecto a las aplicaciones (Paso 6)
GRANT 'user_not_registered' TO 'app_web'@'%';
GRANT 'user_not_registered' TO 'app_movil'@'%';

/* ============================================================================
   5. ACTIVACIÓN DE ROLES POR DEFECTO (SET DEFAULT ROLE)
   ============================================================================ */
SET DEFAULT ROLE 'superadmin' TO 'hector.morales'@'%';
SET DEFAULT ROLE 'admin' TO 'marco.ramirez'@'%';
SET DEFAULT ROLE 'support' TO 'yuliana.mendoza'@'%';

SET DEFAULT ROLE 'user_not_registered' TO 'app_web'@'%';
SET DEFAULT ROLE 'user_not_registered' TO 'app_movil'@'%';

-- Aplicar cambios de privilegios
FLUSH PRIVILEGES;

/* ============================================================================
   6. VERIFICACIONES EN TERMINAL
   ============================================================================ */
-- Verificar usuarios remotos creados
SELECT user, host FROM mysql.user WHERE host = '%';

-- Verificar roles asignados a los usuarios
SELECT
    FROM_USER AS Rol,
    FROM_HOST AS Host_Rol,
    TO_USER AS Usuario,
    TO_HOST AS Host_Usuario
FROM mysql.role_edges
ORDER BY FROM_USER, TO_USER;