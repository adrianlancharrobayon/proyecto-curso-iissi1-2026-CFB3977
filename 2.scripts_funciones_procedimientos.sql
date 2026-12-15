-- =============================================================
-- TIENDA DE VIDEOJUEGOS DIGITALES
-- Script 2: Funciones y procedimientos
-- Ejecutar despues del script 1.
-- =============================================================

USE tiendaVideojuegos;

DROP PROCEDURE IF EXISTS registrar_cliente;
DROP PROCEDURE IF EXISTS registrar_administrador;
DROP PROCEDURE IF EXISTS crear_suscripcion;
DROP PROCEDURE IF EXISTS cancelar_suscripcion;
DROP PROCEDURE IF EXISTS solicitar_devolucion;
DROP PROCEDURE IF EXISTS gestionar_devolucion;
DROP PROCEDURE IF EXISTS crear_pedido;
DROP PROCEDURE IF EXISTS borrar_pedido;
DROP PROCEDURE IF EXISTS borrar_usuario;
DROP PROCEDURE IF EXISTS dar_de_baja_producto;
DROP PROCEDURE IF EXISTS borrar_devolucion_rechazada;
DROP FUNCTION IF EXISTS calcular_precio_con_descuento;
DROP FUNCTION IF EXISTS calcular_importe_linea;

DELIMITER //

-- -------------------------------------------------------------
-- Funcion: calcular_precio_con_descuento
-- Si el cliente tiene una suscripcion activa en la fecha de compra,
-- se aplica un descuento del 20 por ciento.
-- -------------------------------------------------------------
CREATE FUNCTION calcular_precio_con_descuento(
    p_precio DECIMAL(10, 2),
    p_suscripcionActiva BOOLEAN
)
RETURNS DECIMAL(10, 2)
DETERMINISTIC
BEGIN
    DECLARE precioFinal DECIMAL(10, 2);

    IF p_suscripcionActiva = TRUE THEN
        SET precioFinal = ROUND(p_precio * 0.80, 2);
    ELSE
        SET precioFinal = p_precio;
    END IF;

    RETURN precioFinal;
END//

-- -------------------------------------------------------------
-- Funcion: calcular_importe_linea
-- Calcula el importe de una linea de pedido.
-- -------------------------------------------------------------
CREATE FUNCTION calcular_importe_linea(
    p_precio DECIMAL(10, 2),
    p_cantidad INT
)
RETURNS DECIMAL(10, 2)
DETERMINISTIC
BEGIN
    RETURN ROUND(p_precio * p_cantidad, 2);
END//

-- -------------------------------------------------------------
-- Procedimiento: registrar_cliente
-- Crea el usuario y, a continuacion, su registro como cliente.
-- Se usa una transaccion para que se creen los dos registros
-- o no se cree ninguno.
-- -------------------------------------------------------------
CREATE PROCEDURE registrar_cliente(
    IN p_email VARCHAR(255),
    IN p_contrasena VARCHAR(255),
    IN p_nombre VARCHAR(255),
    IN p_edad INT
)
BEGIN
    DECLARE v_usuarioId INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se ha podido registrar el cliente.';
    END;

    START TRANSACTION;

    INSERT INTO Usuario (email, contrasena, fechaAlta)
    VALUES (p_email, p_contrasena, CURDATE());

    SET v_usuarioId = LAST_INSERT_ID();

    INSERT INTO Cliente (usuarioId, nombre, edad)
    VALUES (v_usuarioId, p_nombre, p_edad);

    COMMIT;

    SELECT v_usuarioId AS usuarioCreado;
END//

-- -------------------------------------------------------------
-- Procedimiento: registrar_administrador
-- Crea el usuario y su registro como administrador.
-- -------------------------------------------------------------
CREATE PROCEDURE registrar_administrador(
    IN p_email VARCHAR(255),
    IN p_contrasena VARCHAR(255),
    IN p_nombre VARCHAR(255)
)
BEGIN
    DECLARE v_usuarioId INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se ha podido registrar el administrador.';
    END;

    START TRANSACTION;

    INSERT INTO Usuario (email, contrasena, fechaAlta)
    VALUES (p_email, p_contrasena, CURDATE());

    SET v_usuarioId = LAST_INSERT_ID();

    INSERT INTO Administrador (usuarioId, nombre)
    VALUES (v_usuarioId, p_nombre);

    COMMIT;

    SELECT v_usuarioId AS usuarioCreado;
END//

-- -------------------------------------------------------------
-- Procedimiento: crear_pedido
-- Crea un pedido con su primera linea. Asi el pedido nace con
-- un importe mayor que cero. Se pueden anadir mas lineas despues.
-- -------------------------------------------------------------
CREATE PROCEDURE crear_pedido(
    IN p_clienteId INT,
    IN p_productoId INT,
    IN p_cantidad INT
)
BEGIN
    DECLARE v_pedidoId INT;
    DECLARE v_precio DECIMAL(10, 2);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se ha podido crear el pedido.';
    END;

    START TRANSACTION;

    SELECT precioUnitario INTO v_precio
    FROM Producto
    WHERE id = p_productoId;

    INSERT INTO Pedido (fechaCompra, clienteId)
    VALUES (CURDATE(), p_clienteId);

    SET v_pedidoId = LAST_INSERT_ID();

    INSERT INTO LineaPedido (pedidoId, productoId, precioUnitario, cantidad)
    VALUES (v_pedidoId, p_productoId, v_precio, p_cantidad);

    COMMIT;

    SELECT v_pedidoId AS pedidoCreado;
END//

-- -------------------------------------------------------------
-- Procedimiento: borrar_pedido
-- Solo permite borrar el pedido si pertenece al cliente indicado.
-- Sus lineas y su devolucion se borran por ON DELETE CASCADE.
-- -------------------------------------------------------------
CREATE PROCEDURE borrar_pedido(
    IN p_pedidoId INT,
    IN p_clienteId INT
)
BEGIN
    DECLARE v_total INT DEFAULT 0;

    SELECT COUNT(*) INTO v_total
    FROM Pedido
    WHERE id = p_pedidoId AND clienteId = p_clienteId;

    IF v_total = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El pedido no existe o no pertenece a ese cliente.';
    END IF;

    DELETE FROM Pedido
    WHERE id = p_pedidoId AND clienteId = p_clienteId;

    SELECT 'Pedido eliminado' AS resultado;
END//

-- -------------------------------------------------------------
-- Procedimiento: borrar_usuario
-- No permite borrar un usuario cliente que tenga pedidos.
-- -------------------------------------------------------------
CREATE PROCEDURE borrar_usuario(IN p_usuarioId INT)
BEGIN
    DECLARE v_total INT DEFAULT 0;

    SELECT COUNT(*) INTO v_total
    FROM Pedido
    JOIN Cliente ON Pedido.clienteId = Cliente.id
    WHERE Cliente.usuarioId = p_usuarioId;

    IF v_total > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se puede borrar un usuario que tenga pedidos.';
    END IF;

    SELECT COUNT(*) INTO v_total
    FROM Usuario
    WHERE id = p_usuarioId;

    IF v_total = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El usuario indicado no existe.';
    END IF;

    DELETE FROM Usuario
    WHERE id = p_usuarioId;

    SELECT 'Usuario eliminado' AS resultado;
END//

-- -------------------------------------------------------------
-- Procedimiento: dar_de_baja_producto
-- El producto deja de aparecer en el catalogo, pero se conservan
-- las lineas de pedidos antiguos.
-- -------------------------------------------------------------
CREATE PROCEDURE dar_de_baja_producto(IN p_productoId INT)
BEGIN
    DECLARE v_total INT DEFAULT 0;

    SELECT COUNT(*) INTO v_total
    FROM Producto
    WHERE id = p_productoId;

    IF v_total = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El producto indicado no existe.';
    END IF;

    UPDATE Producto
    SET activo = FALSE
    WHERE id = p_productoId;

    SELECT 'Producto dado de baja' AS resultado;
END//

-- -------------------------------------------------------------
-- Procedimiento: borrar_devolucion_rechazada
-- Solo permite eliminar devoluciones cuyo estado sea Rechazada.
-- -------------------------------------------------------------
CREATE PROCEDURE borrar_devolucion_rechazada(IN p_devolucionId INT)
BEGIN
    DECLARE v_estado VARCHAR(20);
    DECLARE v_total INT DEFAULT 0;

    SELECT COUNT(*) INTO v_total
    FROM Devolucion
    WHERE id = p_devolucionId;

    IF v_total = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'La devolucion indicada no existe.';
    END IF;

    SELECT estado INTO v_estado
    FROM Devolucion
    WHERE id = p_devolucionId;

    IF v_estado <> 'Rechazada' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Solo se pueden borrar devoluciones rechazadas.';
    END IF;

    DELETE FROM Devolucion
    WHERE id = p_devolucionId;

    SELECT 'Devolucion eliminada' AS resultado;
END//

-- -------------------------------------------------------------
-- Procedimiento: crear_suscripcion
-- Crea una suscripcion anual de 50 euros.
-- -------------------------------------------------------------
CREATE PROCEDURE crear_suscripcion(IN p_clienteId INT)
BEGIN
    DECLARE v_total INT DEFAULT 0;
    DECLARE v_fechaFin DATE;
    DECLARE v_cancelada BOOLEAN DEFAULT FALSE;

    SELECT COUNT(*) INTO v_total
    FROM Cliente
    WHERE id = p_clienteId;

    IF v_total = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El cliente indicado no existe.';
    END IF;

    SELECT COUNT(*) INTO v_total
    FROM Suscripcion
    WHERE clienteId = p_clienteId;

    IF v_total = 0 THEN
        INSERT INTO Suscripcion (clienteId, precio, fechaInicio, fechaFin, cancelada)
        VALUES (p_clienteId, 50.00, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 1 YEAR), FALSE);
    ELSE
        SELECT fechaFin, cancelada INTO v_fechaFin, v_cancelada
        FROM Suscripcion
        WHERE clienteId = p_clienteId;

        IF v_fechaFin >= CURDATE() AND v_cancelada = FALSE THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El cliente ya tiene una suscripcion activa.';
        ELSE
            UPDATE Suscripcion
            SET precio = 50.00,
                fechaInicio = CURDATE(),
                fechaFin = DATE_ADD(CURDATE(), INTERVAL 1 YEAR),
                cancelada = FALSE
            WHERE clienteId = p_clienteId;
        END IF;
    END IF;

    SELECT id, fechaInicio, fechaFin, cancelada
    FROM Suscripcion
    WHERE clienteId = p_clienteId;
END//

-- -------------------------------------------------------------
-- Procedimiento: cancelar_suscripcion
-- Evita la renovacion, pero mantiene los beneficios hasta fechaFin.
-- -------------------------------------------------------------
CREATE PROCEDURE cancelar_suscripcion(IN p_clienteId INT)
BEGIN
    DECLARE v_total INT DEFAULT 0;

    SELECT COUNT(*) INTO v_total
    FROM Suscripcion
    WHERE clienteId = p_clienteId;

    IF v_total = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El cliente no tiene ninguna suscripcion.';
    END IF;

    UPDATE Suscripcion
    SET cancelada = TRUE
    WHERE clienteId = p_clienteId;

    SELECT fechaFin AS beneficiosHasta
    FROM Suscripcion
    WHERE clienteId = p_clienteId;
END//

-- -------------------------------------------------------------
-- Procedimiento: solicitar_devolucion
-- El trigger del script 4 comprobara el plazo de 7 dias y los DLC.
-- -------------------------------------------------------------
CREATE PROCEDURE solicitar_devolucion(
    IN p_pedidoId INT,
    IN p_motivo TEXT
)
BEGIN
    INSERT INTO Devolucion (pedidoId, motivo, fechaSolicitud, estado)
    VALUES (p_pedidoId, p_motivo, CURDATE(), 'Pendiente');

    SELECT LAST_INSERT_ID() AS devolucionCreada;
END//

-- -------------------------------------------------------------
-- Procedimiento: gestionar_devolucion
-- El administrador puede aprobar o rechazar una solicitud pendiente.
-- El trigger del script 4 fija fechaConfirmacion.
-- -------------------------------------------------------------
CREATE PROCEDURE gestionar_devolucion(
    IN p_devolucionId INT,
    IN p_estado VARCHAR(20)
)
BEGIN
    DECLARE v_total INT DEFAULT 0;
    DECLARE v_estadoActual VARCHAR(20);

    IF p_estado NOT IN ('Aprobada', 'Rechazada') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El estado debe ser Aprobada o Rechazada.';
    END IF;

    SELECT COUNT(*) INTO v_total
    FROM Devolucion
    WHERE id = p_devolucionId;

    IF v_total = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'La devolucion indicada no existe.';
    END IF;

    SELECT estado INTO v_estadoActual
    FROM Devolucion
    WHERE id = p_devolucionId;

    IF v_estadoActual <> 'Pendiente' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Solo se pueden gestionar devoluciones pendientes.';
    END IF;

    UPDATE Devolucion
    SET estado = p_estado
    WHERE id = p_devolucionId;

    SELECT id, estado, fechaConfirmacion
    FROM Devolucion
    WHERE id = p_devolucionId;
END//

DELIMITER ;

-- =============================================================
-- Ejemplos de uso (ejecutar cuando existan datos):
-- CALL registrar_cliente('cliente@correo.com', 'clave1234', 'Nombre', 25);
-- CALL registrar_administrador('admin@correo.com', 'clave1234', 'Admin');
-- CALL crear_pedido(1, 1, 1);
-- CALL borrar_pedido(1, 1);
-- CALL borrar_usuario(1);
-- CALL dar_de_baja_producto(1);
-- CALL borrar_devolucion_rechazada(1);
-- CALL crear_suscripcion(1);
-- CALL cancelar_suscripcion(1);
-- CALL solicitar_devolucion(1, 'El producto no funciona');
-- CALL gestionar_devolucion(1, 'Aprobada');
-- SELECT calcular_precio_con_descuento(50.00, TRUE);
-- SELECT calcular_importe_linea(20.00, 3);
-- =============================================================
