-- =============================================================
-- TIENDA DE VIDEOJUEGOS DIGITALES
-- Script 5: Poblamiento de tablas (datos de prueba)
-- Ejecutar despues de los scripts 1, 2 y 4.
-- Se parte de las tablas vacias creadas con el script 1.
-- =============================================================

USE tiendaVideojuegos;

-- -------------------------------------------------------------
-- 1. Usuarios
-- -------------------------------------------------------------
INSERT INTO Usuario (email, contrasena, fechaAlta) VALUES
('ana@tienda.com', 'anaClave123', CURDATE()),
('luis@tienda.com', 'luisClave123', CURDATE()),
('marta@tienda.com', 'martaClave123', CURDATE()),
('admin@tienda.com', 'adminClave123', CURDATE());

-- -------------------------------------------------------------
-- 2. Clientes y administrador
-- Los identificadores de Usuario son 1, 2, 3 y 4 al partir
-- de las tablas vacias.
-- -------------------------------------------------------------
INSERT INTO Cliente (usuarioId, nombre, edad) VALUES
(1, 'Ana Garcia', 25),
(2, 'Luis Perez', 22),
(3, 'Marta Ruiz', 16);

INSERT INTO Administrador (usuarioId, nombre) VALUES
(4, 'Administrador Principal');

-- -------------------------------------------------------------
-- 3. Productos
-- -------------------------------------------------------------
INSERT INTO Producto (precioUnitario, pegi, tipoProducto, genero, nombre, plataforma) VALUES
(59.99, 18, 'videojuego', 'Accion', 'Shadow Warrior', 'PC'),
(39.99, 12, 'videojuego', 'RPG', 'Reinos Perdidos', 'PS5'),
(69.99, 3, 'videojuego', 'Deportes', 'Football 2026', 'PS5'),
(14.99, 18, 'DLC', 'Accion', 'Shadow Warrior - Expansion', 'PC'),
(19.99, 3, 'videojuego', 'Puzzle', 'Puzzle Kids', 'Nintendo Switch'),
(9.99, 16, 'DLC', 'RPG', 'Reinos Perdidos - Expansion', 'PS5'),
(29.99, 7, 'videojuego', 'Aventura', 'Isla Misteriosa', 'PC');

-- -------------------------------------------------------------
-- 4. Suscripciones
-- Ana tiene una suscripcion activa.
-- Luis tiene una suscripcion caducada.
-- -------------------------------------------------------------
INSERT INTO Suscripcion (clienteId, precio, fechaInicio, fechaFin, cancelada) VALUES
(1, 50.00, DATE_SUB(CURDATE(), INTERVAL 2 MONTH), DATE_ADD(CURDATE(), INTERVAL 10 MONTH), FALSE),
(2, 50.00, DATE_SUB(CURDATE(), INTERVAL 2 YEAR), DATE_SUB(CURDATE(), INTERVAL 1 YEAR), FALSE);

-- -------------------------------------------------------------
-- 5. Pedidos
-- Se usan fechas relativas para que las pruebas funcionen
-- independientemente del dia en el que se ejecute el script.
-- -------------------------------------------------------------
INSERT INTO Pedido (fechaCompra, clienteId) VALUES
(DATE_SUB(CURDATE(), INTERVAL 2 DAY), 1),
(DATE_SUB(CURDATE(), INTERVAL 15 DAY), 1),
(DATE_SUB(CURDATE(), INTERVAL 2 DAY), 2),
(DATE_SUB(CURDATE(), INTERVAL 3 DAY), 3),
(DATE_SUB(CURDATE(), INTERVAL 1 DAY), 2);

-- -------------------------------------------------------------
-- 6. Lineas de pedido
-- El trigger comprobar_linea_pedido sustituye el precio indicado
-- por el precio del catalogo y aplica el descuento si corresponde.
-- Ana tiene un 20 por ciento de descuento en sus pedidos.
-- -------------------------------------------------------------
INSERT INTO LineaPedido (pedidoId, productoId, precioUnitario, cantidad) VALUES
(1, 1, 59.99, 1),
(1, 2, 39.99, 2),
(2, 3, 69.99, 1),
(3, 1, 59.99, 1),
(4, 2, 39.99, 1),
(4, 3, 69.99, 1),
(5, 6, 9.99, 1);

-- -------------------------------------------------------------
-- 7. Devoluciones
-- Pedido 1: se solicito hace 2 dias, debe quedar Pendiente.
-- Pedido 2: se solicito hace 15 dias, debe quedar Rechazada.
-- -------------------------------------------------------------
INSERT INTO Devolucion (pedidoId, motivo, fechaSolicitud, estado) VALUES
(1, 'El juego no funciona correctamente', CURDATE(), 'Pendiente'),
(2, 'El producto no cumple las expectativas', CURDATE(), 'Pendiente');

-- -------------------------------------------------------------
-- 8. Consultas para comprobar los datos insertados
-- -------------------------------------------------------------
SELECT * FROM Usuario;
SELECT * FROM Cliente;
SELECT * FROM Administrador;
SELECT * FROM Producto;
SELECT * FROM Pedido;
SELECT * FROM LineaPedido;
SELECT * FROM Suscripcion;
SELECT * FROM Devolucion;

-- Comprobar el importe de los pedidos.
SELECT Pedido.id AS pedidoId,
       SUM(LineaPedido.precioUnitario * LineaPedido.cantidad) AS importeTotal
FROM Pedido
JOIN LineaPedido ON Pedido.id = LineaPedido.pedidoId
GROUP BY Pedido.id;

-- Comprobar los precios guardados con y sin suscripcion.
-- Para Ana se habra aplicado el descuento del 20 por ciento.
SELECT Pedido.id AS pedidoId, Cliente.nombre,
       Producto.nombre AS producto, Producto.precioUnitario AS precioCatalogo,
       LineaPedido.precioUnitario AS precioPagado
FROM LineaPedido
JOIN Pedido ON LineaPedido.pedidoId = Pedido.id
JOIN Cliente ON Pedido.clienteId = Cliente.id
JOIN Producto ON LineaPedido.productoId = Producto.id;

-- Comprobar que la devolucion del pedido 1 esta Pendiente
-- y la del pedido 2 esta Rechazada.
SELECT * FROM Devolucion;

-- -------------------------------------------------------------
-- Pruebas negativas: ejecutar una a una y comprobar el error.
-- No se ejecutan automaticamente para que el resto del script
-- pueda terminar correctamente.
-- -------------------------------------------------------------

-- 1. Contraseña con menos de 8 caracteres (debe fallar):
-- INSERT INTO Usuario (email, contrasena, fechaAlta)
-- VALUES ('error@tienda.com', '12345', CURDATE());

-- 2. Producto con PEGI no permitido (debe fallar):
-- INSERT INTO Producto (precioUnitario, pegi, tipoProducto, genero, nombre, plataforma)
-- VALUES (20.00, 10, 'videojuego', 'Accion', 'Juego de prueba', 'PC');

-- 3. Un menor intenta comprar PEGI 18 (debe fallar):
-- CALL crear_pedido(3, 1, 1);

-- 4. Intentar devolver un pedido que contiene un DLC (debe fallar):
-- CALL solicitar_devolucion(5, 'Prueba de devolucion de DLC');

-- 5. Intentar insertar una cantidad superior a 100 (debe fallar):
-- INSERT INTO LineaPedido (pedidoId, productoId, precioUnitario, cantidad)
-- VALUES (3, 7, 29.99, 150);

-- =============================================================
-- Fin del script 5.
-- =============================================================
