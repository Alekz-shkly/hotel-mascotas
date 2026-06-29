Sistema de Gestión Hotel de Mascotas PAW RESORT

Este proyecto es una aplicación web integral para la administración de un hotel de mascotas. Permite gestionar reservaciones, clientes, expedientes médicos, bitácoras operativas (alimentación, paseos, limpieza) y administración de personal.

------------------------------------------
CONTENIDO DEL ARCHIVO sistema.tgz

El paquete comprimido contiene la siguiente estructura de directorios y archivos fuente:

/templates: Contiene todos los archivos HTML (Interfaz de usuario y Vistas).

login.html, dashboard_empleado.html, empleado_reservas.html, etc.

/static: Recursos estáticos.

/uploads: Carpeta destino para fotos de perfil de mascotas.

style.css: Hojas de estilo y recursos gráficos.

app.py: Código fuente principal (Backend en Python/Flask). Contiene la lógica de negocio, rutas y conexión a BD.

respaldo.sql: Script SQL completo para restaurar la estructura y datos de la base de datos.

requirements.txt: Lista de dependencias y librerías Python necesarias.

README.md: Documentación de instalación y despliegue.

---------------------------------------------------------

REQUISITOS DEL SISTEMA 

Hardware
Procesador: Intel Core i3 / AMD Ryzen 3 o superior.

Memoria RAM: Mínimo 4GB (Recomendado 8GB).

Almacenamiento: 500MB libres en disco duro.

Software
Sistema Operativo: macOS, Windows 10/11 o Linux (Ubuntu/Debian).

Lenguaje: Python 3.9 o superior.

Base de Datos: PostgreSQL 13 o superior.

IDE Recomendado: Visual Studio Code (con extensión de Python).

Navegador Web: Google Chrome, Firefox o Safari (actualizados).

-----------------------------------------------------

CONFIGURACION

Sigue estos pasos para levantar el proyecto en un entorno local.

1. Configuración de la Base de Datos
Asegúrate de tener el servicio de PostgreSQL en ejecución.



Abrir terminal y crear la base de datos:

createdb hotel_mascotas

Es posible restaurar el respaldo proporcionado con un solo comando:

psql -U tu_usuario_postgres -d hotel_mascotas < respaldo.sql

(Nota: Sustituir tu_usuario_postgres por el usuario local)

Tambien es posible crear las tablas y relaciones primero para tener una base limpia:

bash psql -U tu_usuario -d hotel_mascotas < basededatos.sql

Y luego llenar las tablas con la información necesaria. El archivo datos.sql incluye los inserts para poblar con la misma información que el archivo respaldo.sql

bash psql -U tu_usuario -d hotel_mascotas < datos.sql

Importante: Abrir el archivo app.py y verificar la función get_db_connection(). Actualizar las credenciales:

conn = psycopg2.connect(
    host="localhost",
    database="hotel_mascotas",
    user="TU_USUARIO",
    password="TU_PASSWORD",
    port="5432"
)

2. Instalación de Dependencias
Se recomienda usar un entorno virtual. En la terminal, dentro de la carpeta del proyecto:

Crear entorno virtual (Opcional):
python3 -m venv venv
source venv/bin/activate  # En Windows: venv\Scripts\activate

Instalar librerías desde requirements.txt:

pip install -r requirements.txt

----------------------------------------------

EJECUCION DEL SISTEMA

Una vez configurada la base de datos e instaladas las librerías:

Ejecutar la aplicación Flask:

python3 app.py

Debería aparecer un mensaje indicando que el servidor corre en el puerto 5001.

Running on http://127.0.0.1:5001

Abrir un navegador web e ir a: http://127.0.0.1:5001

------------------------------------------------------------

CREDENCIALES DE ACCESO DEMO

Para pruebas, el sistema cuenta con los siguientes usuarios pre-cargados en la base de datos:

Rol Gerente (Administrador):

Usuario: admin@hotel.com

Contraseña: admin123

Rol Staff (Empleado - Veterinario):

Usuario: stf2@hotel.com

Contraseña: stf456

Rol Dueño/Cliente :

Usuario: alejandro@prueba.com

Contraseña: 12345


