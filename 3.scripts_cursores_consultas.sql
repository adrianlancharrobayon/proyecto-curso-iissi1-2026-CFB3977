-- =============================================================
-- TIENDA DE VIDEOJUEGOS DIGITALES
-- Script 3: Consultas, vistas y cursor
-- Ejecutar despues de los scripts 1 y 2.
-- =============================================================

USE tiendaVideojuegos;

-- -------------------------------------------------------------
-- 1. CONSULTAS BASICAS
-- -------------------------------------------------------------

-- 1.1. Mostrar todos los usuarios.
SELECT id, email, fechaAlta
FROM Usuario;

-- 1.2. Usuarios que se han dado de alta durante el mes actual.
SELECT email, fechaAlta
FROM Usuario
WHERE MONTH(fechaAlta) = MONTH(CURDATE())
  AND YEAR(fechaAlta) = YEAR(CURDATE());

-- 1.3. Mostrar los clientes con su nombre, edad y correo.
SELECT Cliente.nombre, Cliente.edad, Usuario.email
FROM Cliente
JOIN Usuario ON Cliente.usuarioId = Usuario.id;

-- 1.4. Mostrar los administradores y sus correos.
SELECT Administrador.nombre, Usuario.email
FROM Administrador
JOIN Usuario ON Administrador.usuarioId = Usuario.id;

-- 1.5. Mostrar todos los productos y sus datos.
SELECT nombre, precioUnitario, pegi, tipoProducto, genero, plataforma
FROM Producto
WHERE activo = TRUE;

-- 1.6. Productos PEGI 18 disponibles.

SELECT nombre, precioUnitario, genero, plataforma
FROM Producto
WHERE pegi = 18 AND activo = TRUE;

-- -------------------------------------------------------------
-- 2. CONSULTAS CON JOIN Y CONDICIONES
-- -------------------------------------------------------------

-- 2.1. Pedidos realizados por cada cliente.
SELECT Pedido.id AS pedidoId, Cliente.nombre AS cliente,
       Usuario.email, Pedido.fechaCompra
FROM Pedido
JOIN Cliente ON Pedido.clienteId = Cliente.id
JOIN Usuario ON Cliente.usuarioId = Usuario.id;

-- 2.2. Productos y cantidades de cada pedido.
SELECT LineaPedido.pedidoId, Producto.nombre AS producto,
       LineaPedido.cantidad, LineaPedido.precioUnitario
FROM LineaPedido
JOIN Producto ON LineaPedido.productoId = Producto.id;

-- 2.3. Devoluciones con el nombre del cliente y el estado.
SELECT Devolucion.id AS devolucionId, Cliente.nombre AS cliente,
       Devolucion.pedidoId, Devolucion.motivo,
       Devolucion.fechaSolicitud, Devolucion.estado
FROM Devolucion
JOIN Pedido ON Devolucion.pedidoId = Pedido.id
JOIN Cliente ON Pedido.clienteId = Cliente.id;

-- 2.4. Suscripciones activas en la fecha actual.
SELECT Cliente.nombre, Suscripcion.precio,
       Suscripcion.fechaInicio, Suscripcion.fechaFin
FROM Suscripcion
JOIN Cliente ON Suscripcion.clienteId = Cliente.id
WHERE CURDATE() BETWEEN Suscripcion.fechaInicio AND Suscripcion.fechaFin;

-- 2.5. Productos que no han sido comprados.
SELECT Producto.id, Producto.nombre
FROM Producto
LEFT JOIN LineaPedido ON Producto.id = LineaPedido.productoId
WHERE LineaPedido.productoId IS NULL;

-- 2.6. Clientes menores de edad y los productos que han comprado.
SELECT Cliente.nombre, Cliente.edad, Producto.nombre AS producto,
       Producto.pegi
FROM Cliente
JOIN Pedido ON Cliente.id = Pedido.clienteId
JOIN LineaPedido ON Pedido.id = LineaPedido.pedidoId
JOIN Producto ON LineaPedido.productoId = Producto.id
WHERE Cliente.edad < 18;

-- -------------------------------------------------------------
-- 3. CONSULTAS CON FUNCIONES AGREGADAS Y GROUP BY
-- -------------------------------------------------------------

-- 3.1. Importe total de cada pedido.
SELECT Pedido.id AS pedidoId,
       COALESCE(SUM(LineaPedido.precioUnitario * LineaPedido.cantidad), 0) AS importeTotal
FROM Pedido
LEFT JOIN LineaPedido ON Pedido.id = LineaPedido.pedidoId
GROUP BY Pedido.id;

-- 3.2. Numero de pedidos realizados por cada cliente.
SELECT Cliente.id AS clienteId, Cliente.nombre,
       COUNT(Pedido.id) AS totalPedidos
FROM Cliente
LEFT JOIN Pedido ON Cliente.id = Pedido.clienteId
GROUP BY Cliente.id, Cliente.nombre;

-- 3.3. Clientes que han realizado mas de 3 pedidos.
SELECT Cliente.id AS clienteId, Cliente.nombre,
       COUNT(Pedido.id) AS totalPedidos
FROM Cliente
JOIN Pedido ON Cliente.id = Pedido.clienteId
GROUP BY Cliente.id, Cliente.nombre
HAVING COUNT(Pedido.id) > 3;

-- 3.4. Productos mas vendidos por numero de unidades.
SELECT Producto.nombre,
       SUM(LineaPedido.cantidad) AS unidadesVendidas
FROM Producto
JOIN LineaPedido ON Producto.id = LineaPedido.productoId
GROUP BY Producto.id, Producto.nombre
ORDER BY unidadesVendidas DESC
LIMIT 5;

-- 3.5. Facturacion agrupada por mes y ano.
SELECT YEAR(Pedido.fechaCompra) AS ano,
       MONTH(Pedido.fechaCompra) AS mes,
       SUM(LineaPedido.precioUnitario * LineaPedido.cantidad) AS facturacion
FROM Pedido
JOIN LineaPedido ON Pedido.id = LineaPedido.pedidoId
GROUP BY YEAR(Pedido.fechaCompra), MONTH(Pedido.fechaCompra)
ORDER BY ano, mes;

-- 3.6. Clientes que han gastado mas de 100 euros.
SELECT Cliente.id AS clienteId, Cliente.nombre,
       SUM(LineaPedido.precioUnitario * LineaPedido.cantidad) AS gastoTotal
FROM Cliente
JOIN Pedido ON Cliente.id = Pedido.clienteId
JOIN LineaPedido ON Pedido.id = LineaPedido.pedidoId
GROUP BY Cliente.id, Cliente.nombre
HAVING gastoTotal > 100;

-- -------------------------------------------------------------
-- 4. CONSULTAS CON SUBCONSULTAS
-- -------------------------------------------------------------

-- 4.1. Cliente con mayor numero de pedidos.
SELECT Cliente.id AS clienteId, Cliente.nombre,
       COUNT(Pedido.id) AS totalPedidos
FROM Cliente
JOIN Pedido ON Cliente.id = Pedido.clienteId
GROUP BY Cliente.id, Cliente.nombre
ORDER BY totalPedidos DESC
LIMIT 1;

-- 4.2. Pedido o pedidos con el importe maximo.
SELECT Pedido.id AS pedidoId,
       SUM(LineaPedido.precioUnitario * LineaPedido.cantidad) AS importeTotal
FROM Pedido
JOIN LineaPedido ON Pedido.id = LineaPedido.pedidoId
GROUP BY Pedido.id
HAVING importeTotal = (
    SELECT MAX(importes.importeTotal)
    FROM (
        SELECT SUM(lp.precioUnitario * lp.cantidad) AS importeTotal
        FROM LineaPedido lp
        GROUP BY lp.pedidoId
    ) AS importes
);

-- 4.3. Productos que no se han comprado nunca.
SELECT Producto.nombre
FROM Producto
WHERE Producto.id NOT IN (
    SELECT LineaPedido.productoId
    FROM LineaPedido
);

-- 4.4. Clientes que han comprado algun producto PEGI 18.
SELECT Cliente.id, Cliente.nombre
FROM Cliente
WHERE Cliente.id IN (
    SELECT Pedido.clienteId
    FROM Pedido
    JOIN LineaPedido ON Pedido.id = LineaPedido.pedidoId
    JOIN Producto ON LineaPedido.productoId = Producto.id
    WHERE Producto.pegi = 18
);

-- -------------------------------------------------------------
-- 5. VISTA CON LOS IMPORTES DE LOS PEDIDOS
-- -------------------------------------------------------------
CREATE OR REPLACE VIEW v_importes_pedidos AS
SELECT Pedido.id AS pedidoId,
       Cliente.id AS clienteId,
       Cliente.nombre AS nombreCliente,
       Pedido.fechaCompra,
       COALESCE(SUM(LineaPedido.precioUnitario * LineaPedido.cantidad), 0) AS importeTotal
FROM Pedido
JOIN Cliente ON Pedido.clienteId = Cliente.id
LEFT JOIN LineaPedido ON Pedido.id = LineaPedido.pedidoId
GROUP BY Pedido.id, Cliente.id, Cliente.nombre, Pedido.fechaCompra;

-- Consultar la vista ordenando los pedidos de mayor a menor importe.
SELECT *
FROM v_importes_pedidos
ORDER BY importeTotal DESC;

-- -------------------------------------------------------------
-- 6. CURSOR
-- Recorre los pedidos y prepara un resumen de sus importes.
-- -------------------------------------------------------------
DROP PROCEDURE IF EXISTS mostrar_importes_pedidos_cursor;

DELIMITER //

CREATE PROCEDURE mostrar_importes_pedidos_cursor()
BEGIN
    DECLARE fin INT DEFAULT 0;
    DECLARE v_pedidoId INT;
    DECLARE v_importe DECIMAL(10, 2);
    DECLARE v_resumen TEXT DEFAULT '';

    DECLARE cursor_pedidos CURSOR FOR
        SELECT id
        FROM Pedido
        ORDER BY id;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET fin = 1;

    OPEN cursor_pedidos;

    bucle_pedidos: LOOP
        FETCH cursor_pedidos INTO v_pedidoId;

        IF fin = 1 THEN
            LEAVE bucle_pedidos;
        END IF;

        SELECT COALESCE(SUM(calcular_importe_linea(LineaPedido.precioUnitario, LineaPedido.cantidad)), 0)
        INTO v_importe
        FROM LineaPedido
        WHERE LineaPedido.pedidoId = v_pedidoId;

        SET v_resumen = CONCAT(
            v_resumen,
            'Pedido ', v_pedidoId,
            ' - Importe: ', CAST(v_importe AS CHAR), ' euros',
            CHAR(10)
        );
    END LOOP;

    CLOSE cursor_pedidos;

    SELECT v_resumen AS resumenPedidos;
END//

DELIMITER ;

-- Para ejecutar el cursor:
-- CALL mostrar_importes_pedidos_cursor();

-- =============================================================
-- Fin del script 3.
-- =============================================================