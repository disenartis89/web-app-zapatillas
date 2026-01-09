# Tienda de Zapatillas - Laravel App
# Autor_Raquel Carneiro Ferreiro

Este es un proyecto de tienda online de zapatillas desarrollado con Laravel 10.

## Características

- Gestión de usuarios con roles (Administrador y Cliente).
- Panel de administración para gestionar productos, usuarios y pedidos.
- Catálogo público de productos.
- Carrito de compras para usuarios clientes.
- Historial de pedidos (diferenciado para admin y usuarios).
- Autenticación y autorización con Laravel Breeze.
- Interfaz basada en AdminLTE.
# zapatillas-app
App de prueba venta de zapatillas

# Instalación
Pasos para ejecutar el proyecto Laravel

1. Descomprimir el archivo en su máquina local.

2. Abrir consola y ubicarse en la carpeta del proyecto.

3. Ejecutar: composer install (esto descarga las dependencias)

4. Crear una copia del archivo .env.example y renombrarla a .env:
cp .env.example .env

5. Configurar el archivo .env con los datos de su base de datos local y otros parámetros.

6. Generar la clave de la aplicación:
php artisan key:generate

7. Si hay migraciones, ejecutar la base de datos (si tienes las migraciones incluidas):
php artisan migrate --seed
(Si usaste migraciones y seeders para llenar la base).

8. Finalmente, ejecutar el servidor local:
php artisan serve

9. Acceder en su navegador a:
http://127.0.0.1:8000/

10. Dentro de la carpeta tenemos una copia de la base de datos: tienda_zapatillas.sql. 