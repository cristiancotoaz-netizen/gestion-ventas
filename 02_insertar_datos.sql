-- Selecciona la base de datos y ejecuta este archivo despues de crear las tablas.
USE gestion_ventas_db;

-- Clientes de ejemplo
INSERT INTO clientes
(nombre, apellido, documento, telefono, correo, ciudad, fecha_registro)
VALUES
('Carlos', 'Perez', '1001001001', '3001234567',
 'carlos.perez@gmail.com', 'Lorica', '2026-11-20'),
('Maria', 'Gomez', '1001001002', '3011234567',
 'maria.gomez@gmail.com', 'Monteria', '2026-11-20'),
('Juan', 'Rodriguez', '1001001003', '3021234567',
 'juan.rodriguez@gmail.com', 'Lorica', '2026-11-21');

-- Productos de ejemplo
INSERT INTO productos (nombre, descripcion, precio, stock, estado)
VALUES
('Camisa', 'Camisa casual para hombre', 45000.00, 20, 'Activo'),
('Pantalon', 'Pantalon casual', 80000.00, 15, 'Activo'),
('Zapatos', 'Zapatos deportivos', 120000.00, 10, 'Activo');

-- Venta de ejemplo del cliente con id_cliente = 1
INSERT INTO ventas (id_cliente, total, estado)
VALUES (1, 125000.00, 'Pagada');

-- Detalle de la venta con id_venta = 1
INSERT INTO detalle_venta
(id_venta, id_producto, cantidad, precio_unitario, subtotal)
VALUES
(1, 1, 1, 45000.00, 45000.00),
(1, 2, 1, 80000.00, 80000.00);

-- Verificar los datos insertados
SELECT * FROM clientes;
SELECT * FROM productos;
SELECT * FROM ventas;
SELECT * FROM detalle_venta;
