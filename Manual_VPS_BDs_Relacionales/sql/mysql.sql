USE db_test;

DROP TABLE IF EXISTS `tb_logs`;
CREATE TABLE `tb_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `table_name` varchar(50) NOT NULL,
  `operation_type` enum('INSERT','UPDATE','DELETE') NOT NULL,
  `user_connection` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `operation_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(20) DEFAULT 'SUCCESS',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `tb_products`;
CREATE TABLE `tb_products` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `SKU` varchar(50) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text,
  `current_price` decimal(10,2) NOT NULL,
  `current_stock` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`ID`),
  UNIQUE KEY `SKU` (`SKU`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `tb_users`;
CREATE TABLE `tb_users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `nickname` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `status` enum('active','inactive','suspended') DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `last_login` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TRIGGER `trg_users_after_insert` AFTER INSERT ON `tb_users` FOR EACH ROW INSERT INTO tb_logs (table_name, operation_type, user_connection, description) VALUES ('tb_users', 'INSERT', USER(), CONCAT('Nuevo usuario registrado: ID=', NEW.id, ', Nickname=', NEW.nickname));

CREATE TRIGGER `trg_users_after_update` AFTER UPDATE ON `tb_users` FOR EACH ROW INSERT INTO tb_logs (table_name, operation_type, user_connection, description) VALUES ('tb_users', 'UPDATE', USER(), CONCAT('Usuario ID=', NEW.id, ' modificado.'));

CREATE TRIGGER `trg_users_after_delete` AFTER DELETE ON `tb_users` FOR EACH ROW INSERT INTO tb_logs (table_name, operation_type, user_connection, description) VALUES ('tb_users', 'DELETE', USER(), CONCAT('Usuario eliminado: ID=', OLD.id, ', Email=', OLD.email));

CREATE TRIGGER `trg_products_after_insert` AFTER INSERT ON `tb_products` FOR EACH ROW INSERT INTO tb_logs (table_name, operation_type, user_connection, description) VALUES ('tb_products', 'INSERT', USER(), CONCAT('Nuevo producto registrado: ID=', NEW.ID, ', SKU=', NEW.SKU));

CREATE TRIGGER `trg_products_after_update` AFTER UPDATE ON `tb_products` FOR EACH ROW INSERT INTO tb_logs (table_name, operation_type, user_connection, description) VALUES ('tb_products', 'UPDATE', USER(), CONCAT('Producto ID=', NEW.ID, ' modificado.'));

CREATE TRIGGER `trg_products_after_delete` AFTER DELETE ON `tb_products` FOR EACH ROW INSERT INTO tb_logs (table_name, operation_type, user_connection, description) VALUES ('tb_products', 'DELETE', USER(), CONCAT('Producto eliminado: ID=', OLD.ID, ', SKU=', OLD.SKU));
