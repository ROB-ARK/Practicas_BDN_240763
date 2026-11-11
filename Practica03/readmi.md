# 🗄️ Documentación Técnica del Esquema `db_test`

Este repositorio contiene la arquitectura completa, modelos relacionales y el diccionario de datos interactivo para la base de datos relacional **`db_test`**, diseñada e implementada bajo el motor **MySQL 8.0 (Engine: InnoDB)**.

---

## 📌 1. Descripción de la Práctica

El propósito de esta práctica fue diseñar, normalizar y auditar una base de datos relacional orientada a una plataforma de comercio electrónico (*E-commerce*). El esquema integra entidades para la gestión de usuarios, catálogos de productos, carritos de compra, transacciones financieras, métodos de pago, envíos y un sistema automatizado de **auditoría y trazabilidad**.

### Objetivos Clave:
* Modelar una arquitectura relacional sólida hasta **3ra Forma Normal (3FN)**.
* Implementar mecanismos automatizados de auditoría mediante **Triggers DML** (`INSERT`, `UPDATE`, `DELETE`).
* Crear una capa de abstracción de datos utilizando **Vistas SQL** para consultas analíticas y reportes de trazabilidad.
* Construir una herramienta interactiva para la exploración técnica del **Diccionario de Datos** y el **Modelo Físico Entidad-Relación (ER)**.

---

## 🛠️ 2. Actividades Realizadas

1. **Diseño Estructurado de Entidades (25 Tablas Físicas):**
   * Creación e implementación de tablas primarias con restricciones de integridad referencial (`FOREIGN KEY`), claves primarias (`PRIMARY KEY`) y restricciones de unicidad (`UNIQUE KEY`).

2. **Automatización de Auditoría (72 Triggers):**
   * Programación de 3 triggers por cada tabla de entidad (`AFTER INSERT`, `AFTER UPDATE`, `AFTER DELETE`).
   * Registro automatizado de eventos DML en la tabla central `tb_logs`, capturando:
     * Nombre de la tabla auditada.
     * Tipo de operación (`INSERT`, `UPDATE`, `DELETE`).
     * Usuario de conexión (`USER()`).
     * Estampa de tiempo (`NOW()`).
     * Identificador clave (`NEW.id` / `OLD.id`).

3. **Desarrollo de Vistas (26 Vistas SQL):**
   * **Vista Analítica (`vw_products_by_category`):** Agrupa productos por categoría calculando totales de stock, promedios de precio y precios mínimos/máximos.
   * **Vistas de Trazabilidad (`vw_traceability_*`):** Generación de 25 vistas de cruzamiento entre cada tabla del sistema y la bitácora `tb_logs`.

4. **Desarrollo de Interfaz de Diccionario y Modelo ER:**
   * Creación de una aplicación web de una sola página (SPA) en HTML/JS para inspeccionar columnas, tipos de datos, restricciones, definiciones SQL de vistas y tarjetas del Diagrama Entidad-Relación de los 51 objetos del esquema.

---

## 📊 3. Resultados Obtenidos

La implementación del esquema `db_test` arrojó las siguientes métricas y entregables técnicos:

| Métrica | Cantidad / Valor | Descripción |
| :--- | :---: | :--- |
| **Tablas Físicas** | `25` | Estructuras de almacenamiento con motor InnoDB |
| **Vistas SQL** | `26` | 1 vista analítica + 25 vistas de trazabilidad |
| **Triggers Activos** | `72` | 3 disparadores auditados por tabla |
| **Total de Columnas** | `138` | Atributos tipificados y documentados |
| **Forma Normal** | `3FN` | Cero redundancia y dependencias funcionales óptimas |

---

## 🌎 4. Configuración de Países (Listado del Diccionario de Datos)

En las entidades de ubicación geográfica y perfiles (`tb_addresses` y `tb_people`), el esquema soporta el registro contextual de países con un valor predeterminado (*default*) configurado para la región **Mexico**.

### Cobertura de Países Registrados / Admitidos en el Esquema:
* 🇲🇽 **México** (`DEFAULT`)
* 🇺🇸 **Estados Unidos**
* 🇨🇦 **Canadá**
* 🇪🇸 **España**
* 🇨🇴 **Colombia**
* 🇦🇷 **Argentina**
* 🇨🇱 **Chile**
* 🇵🇪 **Perú**

*(Nota: El dominio de países permite extensión dinámica en `VARCHAR(50)` asegurando compatibilidad con los métodos de envío de `tb_shippings`).*

---

## 📐 5. Modelo Entidad-Relación (ER) y Diccionario

### Estructura de Objetos en el Diccionario HTML:

```text
db_test (Esquema Principal)
 ├── Tablas de Entidad (25)
 │    ├── tb_users, tb_people, tb_addresses, tb_audit_logins
 │    ├── tb_categories, tb_subcategories, tb_products, tb_suppliers
 │    ├── tb_carts, tb_cart_items, tb_orders, tb_order_details
 │    ├── tb_payment_methods, tb_payments, tb_transactions
 │    ├── tb_shippings, tb_reviews, tb_wishlists, tb_wishlist_items
 │    ├── tb_coupons, tb_order_coupons, tb_inventory_movements
 │    └── tb_discounts, tb_notifications, tb_logs
 │
 └── Vistas y Trazabilidad (26)
      ├── vw_products_by_category (Vista Analítica)
      └── vw_traceability_* (25 Vistas de Auditoría por Tabla)
```

### Visualización del Diagrama ER:
La herramienta web adjunta (`diccionario_datos_db_test_corregido.html`) incluye un módulo interactivo que genera las tarjetas del **Diagrama Físico ER** para cada uno de los 51 objetos de la base de datos, mostrando sus claves primarias (`PK`), claves foráneas (`FK`), claves únicas (`UK`) y campos nulos.

---

## 💻 6. Instrucciones de Uso del Diccionario Interactivo

1. Abre el archivo `diccionario_datos_db_test_corregido.html` en cualquier navegador web moderno (Chrome, Firefox, Edge).
2. Utiliza el **buscador lateral** para filtrar entre las 25 tablas y 26 vistas.
3. Haz clic en la pestaña **"Triggers Auditados"** para revisar la sintaxis SQL de los eventos `INSERT`, `UPDATE` y `DELETE`.
4. Selecciona el botón **"Diagrama ER (51 Objetos)"** en la barra superior para explorar la representación gráfica de todas las tarjetas del modelo.