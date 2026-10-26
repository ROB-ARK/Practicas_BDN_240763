# Práctica 1: Implementación y administración de bases de datos en la nube

**Universidad Tecnológica de Xicotepec de Juárez (UTXJ)**  
**Ingeniería en Tecnologías de la Información e Innovación Digital**  
**Materia:** Optativa I: Bases de Datos en la Nube  
**Docente:** M.T.I Marco A. Ramírez Hernández  
**Alumno:** Hector Morales Soto (Matrícula: 240763)  

## Descripción del Proyecto
Este repositorio contiene los archivos de configuración y scripts SQL utilizados para el despliegue de una infraestructura de bases de datos relacionales en un Servidor Privado Virtual (VPS) proveído por Hostinger. La infraestructura se levantó utilizando contenedores de **Docker Compose** e incluye:
- **PostgreSQL 17** (Puerto 40764)
- **MySQL 8.4** (Puerto 40763)
- **pgAdmin 4** (Puerto 40765 - Acceso web remoto)

El proyecto simula el backend de una plataforma de e-commerce, implementando medidas de seguridad como gestión de roles (superadmin, admin, seller, buyer, support, etc.), asignación de privilegios granulares, y sistemas de trazabilidad mediante Triggers y Vistas (`vw_traceability`) para auditar las operaciones de los usuarios.

## Estructura del Repositorio
- `docker-compose.yml`: Archivo de orquestación de los contenedores y volúmenes persistentes.
- `sql/postgresql.sql`: Script de inicialización con la creación de tablas, triggers, vistas, roles y asignación de privilegios para PostgreSQL.
- `sql/mysql.sql`: Script de inicialización equivalente estructurado para el motor MySQL.
- `Reporte_Unidad1_240763.pdf`: Documentación técnica, paso a paso, de la configuración local y remota, junto con los 10 casos de prueba funcionales.

## Despliegue
Para levantar la infraestructura en el servidor, ejecute el siguiente comando en la raíz del directorio donde se encuentra el archivo `docker-compose.yml`:

```bash
docker compose up -d