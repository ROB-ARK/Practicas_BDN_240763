DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'enum_operation_type') THEN
        CREATE TYPE enum_operation_type AS ENUM ('INSERT', 'UPDATE', 'DELETE');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'enum_user_status') THEN
        CREATE TYPE enum_user_status AS ENUM ('active', 'inactive', 'suspended');
    END IF;
END $$;

CREATE TABLE IF NOT EXISTS tb_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation_type enum_operation_type NOT NULL,
    user_connection VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    operation_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'SUCCESS'
);

CREATE TABLE IF NOT EXISTS tb_products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    current_price DECIMAL(10,2) NOT NULL,
    current_stock INT NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS tb_users (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    nickname VARCHAR(50) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    status enum_user_status DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP DEFAULT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP DEFAULT NULL
);

CREATE OR REPLACE FUNCTION fn_trg_users_log() RETURNS TRIGGER
LANGUAGE plpgsql AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        INSERT INTO tb_logs (table_name, operation_type, user_connection, description)
        VALUES ('tb_users', 'INSERT', session_user, format('Nuevo usuario registrado: ID=%s, Nickname=%s', NEW.id, NEW.nickname));
        RETURN NEW;
    ELSIF TG_OP = 'UPDATE' THEN
        INSERT INTO tb_logs (table_name, operation_type, user_connection, description)
        VALUES ('tb_users', 'UPDATE', session_user, format('Usuario ID=%s modificado.', NEW.id));
        RETURN NEW;
    ELSIF TG_OP = 'DELETE' THEN
        INSERT INTO tb_logs (table_name, operation_type, user_connection, description)
        VALUES ('tb_users', 'DELETE', session_user, format('Usuario eliminado: ID=%s, Email=%s', OLD.id, OLD.email));
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;

DROP TRIGGER IF EXISTS trg_users_after_insert ON tb_users;
CREATE TRIGGER trg_users_after_insert AFTER INSERT ON tb_users FOR EACH ROW EXECUTE FUNCTION fn_trg_users_log();

DROP TRIGGER IF EXISTS trg_users_after_update ON tb_users;
CREATE TRIGGER trg_users_after_update AFTER UPDATE ON tb_users FOR EACH ROW EXECUTE FUNCTION fn_trg_users_log();

DROP TRIGGER IF EXISTS trg_users_after_delete ON tb_users;
CREATE TRIGGER trg_users_after_delete AFTER DELETE ON tb_users FOR EACH ROW EXECUTE FUNCTION fn_trg_users_log();

CREATE OR REPLACE FUNCTION fn_trg_products_log() RETURNS TRIGGER
LANGUAGE plpgsql AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        INSERT INTO tb_logs (table_name, operation_type, user_connection, description)
        VALUES ('tb_products', 'INSERT', session_user, format('Nuevo producto registrado: ID=%s, SKU=%s', NEW.id, NEW.sku));
        RETURN NEW;
    ELSIF TG_OP = 'UPDATE' THEN
        INSERT INTO tb_logs (table_name, operation_type, user_connection, description)
        VALUES ('tb_products', 'UPDATE', session_user, format('Producto ID=%s modificado.', NEW.id));
        RETURN NEW;
    ELSIF TG_OP = 'DELETE' THEN
        INSERT INTO tb_logs (table_name, operation_type, user_connection, description)
        VALUES ('tb_products', 'DELETE', session_user, format('Producto eliminado: ID=%s, SKU=%s', OLD.id, OLD.sku));
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;

DROP TRIGGER IF EXISTS trg_products_after_insert ON tb_products;
CREATE TRIGGER trg_products_after_insert AFTER INSERT ON tb_products FOR EACH ROW EXECUTE FUNCTION fn_trg_products_log();

DROP TRIGGER IF EXISTS trg_products_after_update ON tb_products;
CREATE TRIGGER trg_products_after_update AFTER UPDATE ON tb_products FOR EACH ROW EXECUTE FUNCTION fn_trg_products_log();

DROP TRIGGER IF EXISTS trg_products_after_delete ON tb_products;
CREATE TRIGGER trg_products_after_delete AFTER DELETE ON tb_products FOR EACH ROW EXECUTE FUNCTION fn_trg_products_log();
