-- Ejemplos de UPDATE y DELETE.
-- Ejecuta solo si deseas modificar los datos de ejemplo.
USE gestion_ventas_db;

-- Actualizar el telefono del cliente 1
UPDATE clientes
SET telefono = '3009876543'
WHERE id_cliente = 1;

-- Cambiar el precio del producto 1
UPDATE productos
SET precio = 50000.00
WHERE id_producto = 1;

-- Cambiar el estado de la venta 1
UPDATE ventas
SET estado = 'Pagada'
WHERE id_venta = 1;

-- EJEMPLO DE DELETE:
-- Este cliente puede tener ventas relacionadas. Si las tiene, la clave foranea
-- impedira borrarlo hasta eliminar o reasignar primero esas ventas.
-- Descomenta solo si verificaste que el cliente no tiene ventas:
-- DELETE FROM clientes WHERE id_cliente = 3;
