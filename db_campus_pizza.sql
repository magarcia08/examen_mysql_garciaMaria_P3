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
SELECT c.nombre, COUNT(dp.id_pedido), SUM(c.precio)
FROM detalle_pedido dp
JOIN productos p ON dp.id_producto = p.id_producto
JOIN combo_producto cp ON p.id_producto = cp.id_producto
JOIN combos c ON cp.id_combo = c.id_combo
GROUP BY c.id_combo;

-- consulta 3
SELECT tipo_pedido, COUNT(*) AS total_pedidos
FROM pedidos
GROUP BY tipo_pedido;

-- consulta 4
SELECT a.nombre, COUNT(pa.id_adicion) AS adiciones
FROM producto_adicion pa
JOIN adiciones a ON pa.id_adicion = a.id_adicion
GROUP BY a.id_adicion
ORDER BY adiciones DESC;


-- consulta 5
SELECT p.tipo, SUM(dp.cantidad) AS total_vendidos
FROM detalle_pedido dp
JOIN productos p ON dp.id_producto = p.id_producto
GROUP BY p.tipo;

-- consulta 6
SELECT c.nombre, AVG(dp.cantidad) 
FROM pedidos pe
JOIN detalle_pedido dp ON pe.id_pedido = dp.id_pedido
JOIN productos p ON dp.id_producto = p.id_producto
JOIN clientes c ON pe.id_cliente = c.id_cliente
WHERE p.tipo = 'Pizza'
GROUP BY c.id_cliente;

-- consulta 7
SELECT DAYNAME(fecha) AS dia_semana, SUM(dp.cantidad * dp.precio_unitario) AS total_ventas
FROM pedidos pe
JOIN detalle_pedido dp ON pe.id_pedido = dp.id_pedido
GROUP BY dia_semana
ORDER BY total_ventas DESC;


-- consulta 8
SELECT SUM(dp.cantidad) AS total_panzarottis_con_extra_queso
FROM detalle_pedido dp
JOIN productos p ON dp.id_producto = p.id_producto
JOIN producto_adicion pa ON p.id_producto = pa.id_producto
JOIN adiciones a ON pa.id_adicion = a.id_adicion
WHERE p.tipo = 'Panzarotti' AND a.nombre LIKE '%queso%';


-- consulta 9 
SELECT DISTINCT pe.id_pedido
FROM pedidos pe
JOIN detalle_pedido dp ON pe.id_pedido = dp.id_pedido
JOIN combo_producto cp ON dp.id_producto = cp.id_producto
JOIN productos p ON cp.id_producto = p.id_producto
WHERE p.tipo = 'Bebida';

-- consulta 10
SELECT c.nombre, COUNT(p.id_pedido) AS pedidos_realizados
FROM pedidos p
JOIN clientes c ON p.id_cliente = c.id_cliente
WHERE p.fecha >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH)
GROUP BY c.id_cliente
HAVING pedidos_realizados > 5;

-- consulta 11

SELECT p.tipo, SUM(dp.cantidad * dp.precio_unitario) AS total_ingresos
FROM detalle_pedido dp
JOIN productos p ON dp.id_producto = p.id_producto
WHERE p.tipo IN ('Bebida', 'Postre', 'Otro')
GROUP BY p.tipo;

-- consulta 12
SELECT AVG(num_adiciones) AS promedio_adiciones_por_pedido
FROM (
    SELECT pe.id_pedido, COUNT(pa.id_adicion) AS num_adiciones
    FROM pedidos pe
    JOIN detalle_pedido dp ON pe.id_pedido = dp.id_pedido
    JOIN producto_adicion pa ON dp.id_producto = pa.id_producto
    GROUP BY pe.id_pedido
) AS subconsulta;

-- consulta 13
SELECT COUNT(DISTINCT dp.id_pedido) AS total_combos_vendidos
FROM detalle_pedido dp
JOIN combo_producto cp ON dp.id_producto = cp.id_producto
JOIN pedidos pe ON dp.id_pedido = pe.id_pedido
WHERE pe.fecha >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH);

-- consulta 14
SELECT c.nombre
FROM pedidos p
JOIN clientes c ON p.id_cliente = c.id_cliente
GROUP BY c.id_cliente
HAVING SUM(p.tipo_pedido = 'Para llevar') > 0 
   AND SUM(p.tipo_pedido = 'En el lugar') > 0;


-- consulta 15
SELECT COUNT(DISTINCT pa.id_producto) AS productos_personalizados
FROM producto_adicion pa;

-- consulta 16
SELECT pe.id_pedido, COUNT(DISTINCT dp.id_producto) AS productos_diferentes
FROM pedidos pe
JOIN detalle_pedido dp ON pe.id_pedido = dp.id_pedido
GROUP BY pe.id_pedido
HAVING productos_diferentes > 3;

-- consulta 17
SELECT AVG(total_diario) AS promedio_ingresos_por_dia
FROM (
    SELECT DATE(fecha) AS dia, SUM(dp.cantidad * dp.precio_unitario) AS total_diario
    FROM pedidos pe
    JOIN detalle_pedido dp ON pe.id_pedido = dp.id_pedido
    GROUP BY dia
) AS subconsulta;

-- consulta 18
SELECT c.nombre
FROM clientes c
JOIN pedidos pe ON c.id_cliente = pe.id_cliente
LEFT JOIN detalle_pedido dp ON pe.id_pedido = dp.id_pedido
LEFT JOIN productos p ON dp.id_producto = p.id_producto
LEFT JOIN producto_adicion pa ON p.id_producto = pa.id_producto
WHERE p.tipo = 'Pizza'
GROUP BY c.id_cliente
HAVING (COUNT(DISTINCT pa.id_adicion) / COUNT(DISTINCT pe.id_pedido)) > 0.5;


-- consulta 19
SELECT 
  (SUM(CASE WHEN p.tipo IN ('Bebida','Postre','Otro') THEN dp.cantidad * dp.precio_unitario ELSE 0 END) /
   SUM(dp.cantidad * dp.precio_unitario)) * 100 AS porcentaje_no_elaborados
FROM detalle_pedido dp
JOIN productos p ON dp.id_producto = p.id_producto;

-- consulta 20
SELECT DAYNAME(fecha) AS dia_semana, COUNT(*) AS pedidos_para_llevar
FROM pedidos
WHERE tipo_pedido = 'Para llevar'
GROUP BY dia_semana
ORDER BY pedidos_para_llevar DESC
LIMIT 1;