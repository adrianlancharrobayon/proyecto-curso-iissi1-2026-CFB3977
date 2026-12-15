-- =============================================================
-- TIENDA DE VIDEOJUEGOS DIGITALES
-- Script 4: Triggers (disparadores)
-- Ejecutar despues de los scripts 1, 2 y 3.
-- =============================================================

USE tiendaVideojuegos;

DROP TRIGGER IF EXISTS comprobar_cliente_no_administrador;
DROP TRIGGER IF EXISTS comprobar_administrador_no_cliente;
DROP TRIGGER IF EXISTS limitar_pedidos_mes;
DROP TRIGGER IF EXISTS limitar_pedidos_mes_update;
DROP TRIGGER IF EXISTS evitar_pedido_sin_lineas;
DROP TRIGGER IF EXISTS comprobar_linea_pedido;
DROP TRIGGER IF EXISTS comprobar_devolucion;
DROP TRIGGER IF EXISTS actualizar_devolucion;

DELIMITER //

-- -------------------------------------------------------------
-- 1. Un usuario no puede ser cliente y administrador a la vez.
-- -------------------------------------------------------------
CREATE TRIGGER comprobar_cliente_no_administrador
BEFORE INSERT ON Cliente
FOR EACH ROW
BEGIN
    DECLARE v_total INT DEFAULT 0;

    SELECT COUNT(*) INTO v_total
    FROM Administrador
    WHERE usuarioId = NEW.usuarioId;

    IF v_total > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Un usuario no puede ser cliente y administrador a la vez.';
    END IF;
END//

CREATE TRIGGER comprobar_administrador_no_cliente
BEFORE INSERT ON Administrador
FOR EACH ROW
BEGIN
    DECLARE v_total INT DEFAULT 0;

    SELECT COUNT(*) INTO v_total
    FROM Cliente
    WHERE usuarioId = NEW.usuarioId;

    IF v_total > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Un usuario no puede ser cliente y administrador a la vez.';
    END IF;
END//

-- -------------------------------------------------------------
-- 2. Un cliente no puede realizar mas de 10 pedidos en un mes.
-- -------------------------------------------------------------
CREATE TRIGGER limitar_pedidos_mes
BEFORE INSERT ON Pedido
FOR EACH ROW
BEGIN
    DECLARE v_totalPedidos INT DEFAULT 0;

    SELECT COUNT(*) INTO v_totalPedidos
    FROM Pedido
    WHERE clienteId = NEW.clienteId
      AND MONTH(fechaCompra) = MONTH(NEW.fechaCompra)
      AND YEAR(fechaCompra) = YEAR(NEW.fechaCompra);

    IF v_totalPedidos >= 10 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El cliente no puede realizar mas de 10 pedidos en un mes.';
    END IF;
END//

-- Si se cambia la fecha o el cliente de un pedido, se vuelve a
-- comprobar el limite de 10 pedidos en el mes correspondiente.
CREATE TRIGGER limitar_pedidos_mes_update
BEFORE UPDATE ON Pedido
FOR EACH ROW
BEGIN
    DECLARE v_totalPedidos INT DEFAULT 0;

    SELECT COUNT(*) INTO v_totalPedidos
    FROM Pedido
    WHERE clienteId = NEW.clienteId
      AND MONTH(fechaCompra) = MONTH(NEW.fechaCompra)
      AND YEAR(fechaCompra) = YEAR(NEW.fechaCompra)
      AND id <> OLD.id;

    IF v_totalPedidos >= 10 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El cliente no puede tener mas de 10 pedidos en un mes.';
    END IF;
END//

-- -------------------------------------------------------------
-- 3. Comprobar la edad PEGI 18 y aplicar el descuento de suscripcion.
-- El precio guardado en LineaPedido es el precio de esa compra.
-- -------------------------------------------------------------
CREATE TRIGGER comprobar_linea_pedido
BEFORE INSERT ON LineaPedido
FOR EACH ROW
BEGIN
    DECLARE v_edad INT DEFAULT NULL;
    DECLARE v_fechaCompra DATE DEFAULT NULL;
    DECLARE v_pegi INT DEFAULT NULL;
    DECLARE v_precio DECIMAL(10, 2) DEFAULT NULL;
    DECLARE v_activo BOOLEAN DEFAULT TRUE;
    DECLARE v_suscripcionActiva INT DEFAULT 0;

    -- Obtener la edad del cliente y la fecha del pedido.
    SELECT Cliente.edad, Pedido.fechaCompra
    INTO v_edad, v_fechaCompra
    FROM Pedido
    JOIN Cliente ON Pedido.clienteId = Cliente.id
    WHERE Pedido.id = NEW.pedidoId;

    -- Obtener el PEGI y el precio actual del producto.
    SELECT pegi, precioUnitario, activo
    INTO v_pegi, v_precio, v_activo
    FROM Producto
    WHERE id = NEW.productoId;

    -- No se puede comprar un producto que se ha dado de baja.
    IF v_activo = FALSE THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El producto no esta disponible en la tienda.';
    END IF;

    -- Comprobar la restriccion de edad PEGI 18.
    IF v_pegi = 18 AND v_edad < 18 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Un cliente menor de 18 anos no puede comprar un producto PEGI 18.';
    END IF;

    -- Comprobar si el cliente tiene una suscripcion en la fecha de compra.
    SELECT COUNT(*) INTO v_suscripcionActiva
    FROM Pedido
    JOIN Suscripcion ON Pedido.clienteId = Suscripcion.clienteId
    WHERE Pedido.id = NEW.pedidoId
      AND v_fechaCompra BETWEEN Suscripcion.fechaInicio AND Suscripcion.fechaFin;

    -- Guardar el precio del catalogo, aplicando el 20 por ciento si procede.
    SET NEW.precioUnitario = calcular_precio_con_descuento(v_precio, v_suscripcionActiva > 0);
END//

-- No se puede borrar la ultima linea de un pedido, ya que el
-- importe total del pedido debe ser mayor que cero.
CREATE TRIGGER evitar_pedido_sin_lineas
BEFORE DELETE ON LineaPedido
FOR EACH ROW
BEGIN
    DECLARE v_totalLineas INT DEFAULT 0;

    SELECT COUNT(*) INTO v_totalLineas
    FROM LineaPedido
    WHERE pedidoId = OLD.pedidoId;

    IF v_totalLineas <= 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Un pedido debe tener al menos una linea.';
    END IF;
END//

-- -------------------------------------------------------------
-- 4. Comprobar las condiciones para solicitar una devolucion.
-- No se admiten pedidos que contengan algun producto DLC.
-- Si han pasado mas de 7 dias, se rechaza automaticamente.
-- -------------------------------------------------------------
CREATE TRIGGER comprobar_devolucion
BEFORE INSERT ON Devolucion
FOR EACH ROW
BEGIN
    DECLARE v_fechaCompra DATE;
    DECLARE v_totalDLC INT DEFAULT 0;
    DECLARE v_totalLineas INT DEFAULT 0;

    SELECT fechaCompra INTO v_fechaCompra
    FROM Pedido
    WHERE id = NEW.pedidoId;

    IF NEW.fechaSolicitud < v_fechaCompra THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'La fecha de solicitud no puede ser anterior a la compra.';
    END IF;

    SELECT COUNT(*) INTO v_totalLineas
    FROM LineaPedido
    WHERE pedidoId = NEW.pedidoId;

    IF v_totalLineas = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se puede devolver un pedido sin productos.';
    END IF;

    SELECT COUNT(*) INTO v_totalDLC
    FROM LineaPedido
    JOIN Producto ON LineaPedido.productoId = Producto.id
    WHERE LineaPedido.pedidoId = NEW.pedidoId
      AND Producto.tipoProducto = 'DLC';

    IF v_totalDLC > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se pueden devolver pedidos que contengan productos DLC.';
    END IF;

    IF DATEDIFF(NEW.fechaSolicitud, v_fechaCompra) > 7 THEN
        SET NEW.estado = 'Rechazada';
        SET NEW.fechaConfirmacion = NEW.fechaSolicitud;
    ELSE
        SET NEW.estado = 'Pendiente';
        SET NEW.fechaConfirmacion = NULL;
    END IF;
END//

-- -------------------------------------------------------------
-- 5. Al gestionar una devolucion se guarda la fecha de confirmacion.
-- Una devolucion ya resuelta no se puede volver a cambiar.
-- -------------------------------------------------------------
CREATE TRIGGER actualizar_devolucion
BEFORE UPDATE ON Devolucion
FOR EACH ROW
BEGIN
    DECLARE v_fechaCompra DATE;

    IF OLD.estado <> 'Pendiente' AND NEW.estado <> OLD.estado THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'La devolucion ya ha sido resuelta y no se puede cambiar.';
    END IF;

    IF OLD.estado = 'Pendiente' AND NEW.estado IN ('Aprobada', 'Rechazada') THEN
        SELECT fechaCompra INTO v_fechaCompra
        FROM Pedido
        WHERE id = NEW.pedidoId;

        IF DATEDIFF(OLD.fechaSolicitud, v_fechaCompra) > 7 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede aprobar una devolucion solicitada fuera de plazo.';
        END IF;

        SET NEW.fechaConfirmacion = CURDATE();
    END IF;
END//

DELIMITER ;

-- =============================================================
-- Pruebas que deben fallar (ejecutar por separado):
--
-- 1. Un menor intenta comprar PEGI 18:
-- CALL crear_pedido(3, 1, 1);
--
-- 2. Intentar crear el pedido numero 11 del mismo mes:
-- Despues del poblamiento, Cliente 1 tiene 2 pedidos este mes.
-- Ejecutar CALL crear_pedido(1, 3, 1) ocho veces para llegar a 10.
-- La siguiente llamada debe dar error:
-- CALL crear_pedido(1, 3, 1);
--
-- 3. Intentar devolver un pedido que contenga un DLC:
-- CALL solicitar_devolucion(5, 'Prueba de devolucion de DLC');
-- =============================================================
