USE db_test;

/* ============================================================================
   SECCIÓN 1: VERIFICACIÓN DE OBJETOS CREADOS (TABLAS, TRIGGERS, VISTAS)
   ============================================================================ */
-- 1.1 Cantidad total de tablas creadas en la base de datos (Debe ser 25)
SELECT COUNT(*) AS total_tablas 
FROM information_schema.tables 
WHERE table_schema = 'db_test' AND table_type = 'BASE TABLE';

-- 1.2 Cantidad total de triggers implementados (Debe ser 72)
SELECT COUNT(*) AS total_triggers 
FROM information_schema.triggers 
WHERE trigger_schema = 'db_test';

-- 1.3 Cantidad total de vistas implementadas (Debe ser 25)
SELECT COUNT(*) AS total_vistas 
FROM information_schema.views 
WHERE table_schema = 'db_test';


/* ============================================================================
   SECCIÓN 2: VERIFICACIÓN DE ROLES, USUARIOS Y PRIVILEGIOS (RBAC)
   ============================================================================ */
-- 2.1 Lista de usuarios remotos creados en el servidor MySQL
SELECT user, host FROM mysql.user WHERE host = '%';

-- 2.2 Matriz limpia de asignación de roles por usuario (usando GROUP_CONCAT)
SELECT 
    TO_USER AS 'Usuario',
    TO_HOST AS 'Host',
    GROUP_CONCAT(FROM_USER SEPARATOR ', ') AS 'Roles_Asignados'
FROM mysql.role_edges
GROUP BY TO_USER, TO_HOST
ORDER BY TO_USER;

-- 2.3 Roles activos predeterminados (SET DEFAULT ROLE) por usuario
SELECT 
    USER AS 'Usuario',
    DEFAULT_ROLE_USER AS 'Rol_Predeterminado'
FROM mysql.default_roles
ORDER BY USER;

-- 2.4 Comprobar permisos del usuario Superadmin
SHOW GRANTS FOR 'hector_morales'@'%';


/* ============================================================================
   SECCIÓN 3: VALIDACIÓN DE POBLACIÓN MASIVA DE USUARIOS (7,500 USUARIOS)
   ============================================================================ */
-- 3.1 Conteo general de usuarios simulados generados
SELECT COUNT(*) AS total_usuarios FROM tb_users;

-- 3.2 Proporción probabilística de usuarios Activos vs Inactivos (Test 3: ~80% / ~20%)
SELECT 
    status AS 'Estado_Cuenta',
    COUNT(*) AS 'Total_Usuarios',
    ROUND((COUNT(*) * 100.0 / (SELECT COUNT(*) FROM tb_users)), 2) AS 'Porcentaje'
FROM tb_users
GROUP BY status;

-- 3.3 Verificación de integridad referencial entre tb_users y tb_people
SELECT 
    (SELECT COUNT(*) FROM tb_users) AS total_tb_users,
    (SELECT COUNT(*) FROM tb_people) AS total_tb_people,
    IF((SELECT COUNT(*) FROM tb_users) = (SELECT COUNT(*) FROM tb_people), 'OK - ÍNTEGRO', 'ERROR') AS estado_integridad;


/* ============================================================================
   SECCIÓN 4: VALIDACIÓN DE PRODUCTOS POR VENDEDORES REMOTOS (7,000 PRODUCTOS)
   ============================================================================ */
-- 4.1 Total acumulado de productos en inventario
SELECT COUNT(*) AS total_productos FROM tb_products;

-- 4.2 Distribución de inserción masiva por vendedores remotos (seller1 y seller2)
SELECT 
    user_connection AS 'Vendedor_Remoto',
    COUNT(*) AS 'Productos_Insertados'
FROM tb_logs
WHERE table_name = 'tb_products' AND operation_type = 'INSERT'
GROUP BY user_connection;

-- 4.3 Verificación de productos descontinuados (status = b'0')
SELECT 
    status AS 'Estado_Producto',
    COUNT(*) AS 'Total'
FROM tb_products
GROUP BY status;


/* ============================================================================
   SECCIÓN 5: CONSULTA A VISTAS DE TRAZABILIDAD Y AUDITORÍA DE OPERACIONES
   ============================================================================ */
-- 5.1 Monitoreo general de operaciones registradas por los 72 triggers en la bitácora
SELECT 
    operation_type AS 'Tipo_Operacion',
    COUNT(*) AS 'Total_Eventos'
FROM tb_logs
GROUP BY operation_type;

-- 5.2 Consulta a la Vista de Productos por Categoría
SELECT * FROM vw_productos_por_categoria LIMIT 10;

-- 5.3 Consulta a la Vista de Trazabilidad General
SELECT * FROM vw_traceability ORDER BY operation_date DESC LIMIT 15;