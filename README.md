# 📌 CAUCE — Sistema Web de Gestión de Ventas e Inventario

**CAUCE** es una aplicación web full-stack diseñada para administrar el flujo de ventas, el control de inventario y la generación de reportes en tiempo real, integrando una base de datos relacional en MySQL con vistas y procedimientos almacenados.

## ✨ Funcionalidades principales

- **Gestión de ventas:** Registro y consulta detallada de ventas y detalle de productos vendidos.
- **Control de inventario:** Administración de catálogo de productos activos y ajustes de stock.
- **Reportes automatizados:** Consultas optimizadas mediante vistas en MySQL (resumen de ventas por empleado y reportes detallados).
- **Administración de usuarios:** Control de empleados y acceso al sistema.

## 🛠️ Tecnologías utilizadas

- **Backend:** Python (Flask), PyMySQL
- **Frontend:** HTML5, CSS3, JavaScript
- **Base de datos:** MySQL (tablas relacionales, vistas, triggers y procedimientos almacenados)

## ⚙️ Requisitos previos

- Python 3.x
- MySQL Server / MySQL Workbench

## 🚀 Instalación y ejecución local

Para obtener una copia local del proyecto, ejecuta en tu terminal:

```bash
git clone https://github.com/yo-0ss/cauce.git
```

## 🗄️ 2. Importar la Base de Datos

Abre MySQL Workbench

Importa el archivo `cauce_bd.sql` (si no se crea automáticamente, crea primero un esquema llamado `cauce`).

## 🔑 3. Configurar credenciales de MySQL

Edita el archivo donde se encuentra la conexión (`conexion.py`) y ajusta tus datos:

host="localhost"
user="TU_USUARIO"
password="TU_PASSWORD"
database="cauce"

## 📦 4. Instalar dependencias

Dentro de la carpeta del proyecto:

```bash
pip install -r requirements.txt
```

## ▶️ 5. Ejecutar el proyecto

Ejecuta:

```bash
python app.py
```

Si todo está correcto, la aplicación se abrirá en:

http://127.0.0.1:3000/
