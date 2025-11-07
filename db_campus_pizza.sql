DROP DATABASE IF EXISTS campus_pizza;

CREATE DATABASE campus_pizza; 

USE campus_pizza;

CREATE TABLE IF NOT EXISTS productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255),
    tipo ENUM('Pizza', 'Panzarotti', 'Bebida', 'Postre', 'Otro') NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    descripcion TEXT,
    ingredientes TEXT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS ingredientes (
    id_ingrediente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255),
    descripcion TEXT
) ENGINE=InnoDB;


CREATE TABLE IF NOT EXISTS adiciones (
    id_adicion INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255),
    precio_extra DECIMAL(5, 2)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS combos (
    id_combo INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255),
    descripcion TEXT,
    precio DECIMAL(10, 2)
) ENGINE=InnoDB;


CREATE TABLE IF NOT EXISTS pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    fecha DATETIME,
    tipo_pedido ENUM('En el lugar', 'Para llevar') NOT NULL,
    estado ENUM('Pendiente', 'Completado', 'Cancelado') NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS detalle_pedido (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    id_producto INT,
    cantidad INT,
    precio_unitario DECIMAL(10, 2),
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
) ENGINE=InnoDB;


CREATE TABLE IF NOT EXISTS clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255),
    direccion VARCHAR(255),
    telefono VARCHAR(20),
    correo VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS producto_adicion (
    id_producto INT,
    id_adicion INT,
    PRIMARY KEY (id_producto, id_adicion),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto),
    FOREIGN KEY (id_adicion) REFERENCES adiciones(id_adicion)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS combo_producto (
    id_combo INT,
    id_producto INT,
    PRIMARY KEY (id_combo, id_producto),
    FOREIGN KEY (id_combo) REFERENCES combos(id_combo),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
) ENGINE=InnoDB;


select * from productos;

INSERT INTO clientes (nombre, direccion, telefono, correo) VALUES
('Maria Garcia', 'Calle Falsa 123', '555-1234', 'ma@example.com'),
('Julian Alvarez', 'Avenida Siempre Viva 456', '555-5678', 'julian@example.com'),
('Lamine Yamal', 'Calle 7, #890', '555-8765', 'lamine@example.com'),
('Maluma', 'Paseo de la Reforma 100', '555-2345', 'maluma@example.com'),
('Pedro Martínez', 'Calle del Sol 12', '555-6789', 'pedritoelprofemartinez@example.com');

INSERT INTO productos (nombre, tipo, precio, descripcion, ingredientes) VALUES
('Pizza Margherita A La Maria', 'Pizza', 18500, 'Pizza clásica con tomate, mozzarella y albahaca', 'Tomate, mozzarella, albahaca'),
('Pizza Pepperoni de Maluma', 'Pizza', 19450, 'Pizza con pepperoni, mozzarella y salsa de tomate', 'Pepperoni, mozzarella, salsa de tomate'),
('Panzarotti de Pollito', 'Panzarotti', 22000, 'Panzarotti relleno de pollo y queso', 'Pollo, queso, salsa de tomate'),
('Panzarotti Vegetariano', 'Panzarotti', 22500, 'Panzarotti relleno de verduras', 'Espinacas, champiñones, queso'),
('Coca-Cola', 'Bebida', 6000, 'Bebida refrescante', 'Agua carbonatada, azúcar, cafeína'),
('Fanta Naranja', 'Bebida', 5500, 'Bebida refrescante de sabor naranja', 'Agua carbonatada, azúcar, sabor naranja');


INSERT INTO adiciones (nombre, precio_extra) VALUES
('Extra queso', 1.50),
('Pepperoni adicional', 2.00),
('Jalapeños', 1.00),
('Aceitunas negras', 1.20),
('Salsa BBQ', 0.80);

INSERT INTO combos (nombre, descripcion, precio) VALUES
('Combo 1', 'Pizza grande, bebida y postre', 45000),
('Combo 2', 'Pizza mediana, bebida y ensalada', 47000),
('Combo Familiar', '2 pizzas grandes, 2 bebidas y postre', 78000);

INSERT INTO pedidos (id_cliente, fecha, tipo_pedido, estado) VALUES
(1, '2025-11-07 12:30:00', 'En el lugar', 'Pendiente'),
(2, '2025-11-07 13:00:00', 'Para llevar', 'Pendiente'),
(3, '2025-11-07 14:00:00', 'En el lugar', 'Completado'),
(4, '2025-11-07 15:00:00', 'Para llevar', 'Pendiente'),
(5, '2025-11-07 16:00:00', 'En el lugar', 'Pendiente');

INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(1, 1, 1, 78000),
(1, 6, 1, 19500),
(2, 2, 1, 22500),
(2, 6, 1, 21450),
(3, 3, 1, 32000),
(3, 6, 1, 41250),
(4, 1, 1, 65000),
(4, 5, 1, 45000),
(5, 4, 1, 22000),
(5, 6, 1, 19500);

INSERT INTO combo_producto (id_combo, id_producto) VALUES
(1, 1),
(1, 6),
(1, 5),
(2, 1),
(2, 6),
(2, 3),
(3, 1),
(3, 6),
(3, 4),
(3, 5);

select * from combo_producto;

select * from clientes;

-- consulta 1
SELECT p.tipo, p.nombre, SUM(dp.cantidad) AS total_vendidos
FROM detalle_pedido dp
JOIN productos p ON dp.id_producto = p.id_producto
GROUP BY p.id_producto, p.tipo
ORDER BY total_vendidos DESC;

-- consula 2




