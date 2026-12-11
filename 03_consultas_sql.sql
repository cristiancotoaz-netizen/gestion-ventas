-- Consultas DML para la evidencia
USE gestion_ventas_db;

-- Consultar todos los clientes
SELECT * FROM clientes;

-- Consultar productos activos
SELECT nombre, precio, stock
FROM productos
WHERE estado = 'Activo';

-- Consultar clientes de Lorica
SELECT *
FROM clientes
WHERE ciudad = 'Lorica';

-- Consultar ventas
SELECT * FROM ventas;

-- Ventas con datos del cliente
SELECT
    ventas.id_venta,
    clientes.nombre,
    clientes.apellido,
    ventas.fecha_venta,
    ventas.total,
    ventas.estado
FROM ventas
INNER JOIN clientes
    ON ventas.id_cliente = clientes.id_cliente;

-- Detalle de una venta
SELECT
    detalle_venta.id_venta,
    productos.nombre AS producto,
    detalle_venta.cantidad,
    detalle_venta.precio_unitario,
    detalle_venta.subtotal
FROM detalle_venta
INNER JOIN productos
    ON detalle_venta.id_producto = productos.id_producto
WHERE detalle_venta.id_venta = 1;

-- Total de ventas pagadas
SELECT SUM(total) AS total_ventas
FROM ventas
WHERE estado = 'Pagada';
