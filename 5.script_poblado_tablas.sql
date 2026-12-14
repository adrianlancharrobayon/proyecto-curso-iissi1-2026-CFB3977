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

-- =============================================================
-- Fin del script 5.
-- =============================================================
