-- Ejemplos de ALTER TABLE y verificacion
USE gestion_ventas_db;

-- Agregar direccion si aun no existe.
-- Ejecutar esta instruccion una sola vez:
ALTER TABLE clientes ADD COLUMN direccion VARCHAR(150);

-- Ver estructuras
DESCRIBE clientes;
DESCRIBE productos;
DESCRIBE ventas;
DESCRIBE detalle_venta;

-- Ver tablas
SHOW TABLES;

-- Revisar restricciones y relaciones en la estructura de cada tabla
SHOW CREATE TABLE clientes;
SHOW CREATE TABLE productos;
SHOW CREATE TABLE ventas;
SHOW CREATE TABLE detalle_venta;
