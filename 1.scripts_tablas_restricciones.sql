-- =============================================================
-- TIENDA DE VIDEOJUEGOS DIGITALES
-- Script 1: Creacion de tablas y restricciones
-- Compatible con MariaDB 10.4 o superior. Ejecutar desde HeidiSQL.
-- =============================================================

CREATE DATABASE IF NOT EXISTS tiendaVideojuegos
    DEFAULT CHARACTER SET utf8mb4
    COLLATE utf8mb4_general_ci;

USE tiendaVideojuegos;

-- Borramos primero las tablas que tienen claves ajenas.
DROP TABLE IF EXISTS Devolucion;
DROP TABLE IF EXISTS Suscripcion;
DROP TABLE IF EXISTS LineaPedido;
DROP TABLE IF EXISTS Pedido;
DROP TABLE IF EXISTS Producto;
DROP TABLE IF EXISTS Administrador;
DROP TABLE IF EXISTS Cliente;
DROP TABLE IF EXISTS Usuario;

-- -------------------------------------------------------------
-- Tabla Usuario
-- Datos comunes a clientes y administradores.
-- -------------------------------------------------------------
CREATE TABLE Usuario (
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(255) NOT NULL UNIQUE
        CHECK (email LIKE '%_@_%._%'),
    contrasena VARCHAR(255) NOT NULL
        CHECK (CHAR_LENGTH(contrasena) >= 8),
    fechaAlta DATE NOT NULL
) ENGINE=InnoDB;

-- -------------------------------------------------------------
-- Tabla Cliente
-- Cada cliente esta relacionado con un unico usuario.
-- -------------------------------------------------------------
CREATE TABLE Cliente (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usuarioId INT NOT NULL UNIQUE,
    nombre VARCHAR(255) NOT NULL,
    edad INT NOT NULL CHECK (edad >= 0),
    FOREIGN KEY (usuarioId) REFERENCES Usuario(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- -------------------------------------------------------------
-- Tabla Administrador
-- Cada administrador esta relacionado con un unico usuario.
-- -------------------------------------------------------------
CREATE TABLE Administrador (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usuarioId INT NOT NULL UNIQUE,
    nombre VARCHAR(255) NOT NULL,
    FOREIGN KEY (usuarioId) REFERENCES Usuario(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- -------------------------------------------------------------
-- Tabla Producto
-- tipoProducto: 'videojuego' o 'DLC'.
-- pegi: 0, 3, 7, 12, 16 o 18.
-- -------------------------------------------------------------
CREATE TABLE Producto (
    id INT PRIMARY KEY AUTO_INCREMENT,
    precioUnitario DECIMAL(10, 2) NOT NULL CHECK (precioUnitario > 0),
    pegi INT NOT NULL CHECK (pegi IN (0, 3, 7, 12, 16, 18)),
    tipoProducto VARCHAR(20) NOT NULL
        CHECK (tipoProducto IN ('videojuego', 'DLC')),
    genero VARCHAR(100) NOT NULL,
    nombre VARCHAR(255) NOT NULL,
    plataforma VARCHAR(100) NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

-- -------------------------------------------------------------
-- Tabla Pedido
-- El importe se calcula sumando las lineas del pedido.
-- -------------------------------------------------------------
CREATE TABLE Pedido (
    id INT PRIMARY KEY AUTO_INCREMENT,
    fechaCompra DATE NOT NULL,
    clienteId INT NOT NULL,
    FOREIGN KEY (clienteId) REFERENCES Cliente(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- -------------------------------------------------------------
-- Tabla LineaPedido
-- Guarda el precio por unidad en el momento de la compra.
-- Un producto no puede repetirse en el mismo pedido.
-- -------------------------------------------------------------
CREATE TABLE LineaPedido (
    id INT PRIMARY KEY AUTO_INCREMENT,
    pedidoId INT NOT NULL,
    productoId INT NOT NULL,
    precioUnitario DECIMAL(10, 2) NOT NULL CHECK (precioUnitario > 0),
    cantidad INT NOT NULL CHECK (cantidad > 0 AND cantidad <= 100),
    FOREIGN KEY (pedidoId) REFERENCES Pedido(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (productoId) REFERENCES Producto(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    UNIQUE (pedidoId, productoId)
) ENGINE=InnoDB;

-- -------------------------------------------------------------
-- Tabla Suscripcion
-- Cada cliente puede tener como maximo una suscripcion.
-- El precio anual es de 50 euros.
-- cancelada indica que no debe renovarse; los beneficios siguen
-- hasta fechaFin.
-- -------------------------------------------------------------
CREATE TABLE Suscripcion (
    id INT PRIMARY KEY AUTO_INCREMENT,
    clienteId INT NOT NULL UNIQUE,
    precio DECIMAL(10, 2) NOT NULL DEFAULT 50.00
        CHECK (precio = 50.00),
    fechaInicio DATE NOT NULL,
    fechaFin DATE NOT NULL,
    cancelada BOOLEAN NOT NULL DEFAULT FALSE,
    CHECK (fechaFin >= fechaInicio),
    FOREIGN KEY (clienteId) REFERENCES Cliente(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- -------------------------------------------------------------
-- Tabla Devolucion
-- Cada pedido puede tener como maximo una devolucion.
-- estado puede ser Pendiente, Aprobada o Rechazada.
-- -------------------------------------------------------------
CREATE TABLE Devolucion (
    id INT PRIMARY KEY AUTO_INCREMENT,
    pedidoId INT NOT NULL UNIQUE,
    motivo TEXT NOT NULL,
    fechaSolicitud DATE NOT NULL,
    fechaConfirmacion DATE,
    estado VARCHAR(20) NOT NULL DEFAULT 'Pendiente'
        CHECK (estado IN ('Pendiente', 'Aprobada', 'Rechazada')),
    FOREIGN KEY (pedidoId) REFERENCES Pedido(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- =============================================================
-- Fin del script 1.
-- A continuacion, ejecutar el script 2.
-- =============================================================