# Práctica 2: Conexiones Remotas para Bases de Datos SQL y Triggers de Auditoría

* **Asignatura:** Optativa I: Bases de Datos en la Nube
* **Carrera:** Ingeniería en Tecnologías de la Información e Innovación Digital
* **Docente:** MTI Marco A. Ramírez Hernández
* **Periodo:** Septiembre - Diciembre 2026
* **Estado:** 🟢 Concluido

---

## 📌 Descripción General
En esta práctica se configuró un entorno de base de datos MySQL local/remoto (`db_test`) para la administración de usuarios, gestión de permisos remotos, carga masiva de datos y automatización de auditoría mediante triggers. Además, se aplicó control de versiones utilizando Git para la gestión y fusión de ramas de desarrollo.

---

## 🚀 Objetivos Alcanzados
1. **Administración de Usuarios y Accesos Remotos:**
   - Creación y gestión del usuario remoto `yuliana.mendoza` con permisos específicos sobre `db_test`.
   - Asignación de privilegios de lectura, inserción, actualización y eliminación (`SELECT`, `INSERT`, `UPDATE`, `DELETE`).

2. **Carga Masiva de Datos:**
   - Importación de un conjunto masivo de datos (5,000 registros) a la tabla `tb_products` desde un archivo `.csv` mediante `LOAD DATA LOCAL INFILE`.

3. **Sistema de Auditoría Automática (Triggers):**
   - Implementación de triggers de auditoría vinculados a la tabla `tb_logs` para capturar eventos de `INSERT`, `UPDATE` y `DELETE`.
   - Registro automático de metadatos: tipo de operación, usuario de conexión, descripción del evento y marca de tiempo (`operation_date`).

4. **Control de Versiones y Git Workflows:**
   - Desarrollo de cambios dentro de ramas dedicadas (`Practica02`).
   - Resolución de conflictos de sincronización y fusión exitosa (*merge*) hacia la rama principal (`master`/`main`).

---

## 🗄️ Estructura de la Base de Datos

### Tabla de Auditoría (`tb_logs`)
```sql
CREATE TABLE tb_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation_type ENUM('INSERT', 'UPDATE', 'DELETE') NOT NULL,
    user_connection VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    operation_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'SUCCESS'
);
