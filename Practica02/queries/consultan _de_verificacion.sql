USE db_test;

SELECT COUNT(*) AS total_productos FROM tb_products;

SELECT * FROM tb_products LIMIT 5;

SELECT id, first_name, last_name, email, nickname, status 
FROM tb_users;

SELECT id, table_name, operation_type, user_connection, description, operation_date, status 
FROM tb_logs 
ORDER BY id DESC;

SHOW TRIGGERS FROM db_test;

SHOW GRANTS FOR 'yuliana.mendoza'@'%';