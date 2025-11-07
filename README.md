# Campus Pizza - Sistema de Gestión de Pizzería
## Descripción General

Campus Pizza es un sistema de gestión de base de datos diseñado para administrar de forma eficiente los productos, combos, pedidos y clientes de una pizzería.
El propósito principal es centralizar la información y facilitar la toma de decisiones relacionadas con ventas, inventario y preferencias de los clientes.

Dentro del archivo db_campus_pizza.sql se encuentra todo lo relacionado con create table, insert into, y las consultas.

##  Objetivo del Proyecto

Implementar un modelo de base de datos relacional en MySQL que permita:

Registrar productos elaborados (pizzas, panzarottis) y no elaborados (bebidas, postres, etc.).

Gestionar adiciones y personalizaciones de pedidos.

Administrar combos de productos.

Registrar pedidos para recoger o consumir en el lugar.

Obtener información analítica mediante consultas SQL.

## Modelo Conceptual 

![alt text](https://i.ibb.co/Xx51sTdj/Captura-desde-2025-11-07-16-00-41.png)

## Modelo Logico 

![alt text](https://i.ibb.co/HpnfJ1P7/Captura-desde-2025-11-07-16-01-30.png)


## Para mejor visualización: https://drive.google.com/drive/folders/1jILmQvKJ19KqF6aWLdA0fdx3g8Az1Iw6?usp=sharing

## Características Principales

Gestión de Productos:
Registro completo de pizzas, panzarottis, bebidas, postres y otros productos.
Se incluyen ingredientes y categorías para cada tipo de producto.

Gestión de Adiciones:
Permite agregar extras (queso, salsas, carnes, etc.) a los productos.

Gestión de Combos:
Configuración de combos que agrupan varios productos a un precio especial.

Gestión de Pedidos:
Registro de pedidos para recoger o consumir en la pizzería, con opción de personalización.

Gestión del Menú:
Control y actualización del menú disponible según la oferta vigente.

## Estructura del Proyecto
Archivo	Descripción
01_Estructura.sql	Contiene la definición completa de la base de datos: tablas, claves primarias y foráneas.
02_Datos.sql	Incluye los scripts de inserción de datos de prueba realistas.
README.md	Documento descriptivo del proyecto, consultas SQL y su explicación.
 ## Instrucciones de Ejecución
1. Crear la base de datos
CREATE DATABASE campus_pizza;
USE campus_pizza;

2. Ejecutar el archivo de estructura

Ejecuta el script:

db_campus_pizza;

3. Cargar los datos insert into dentro de

db_campus_pizza;

4. Verificar las tablas

SHOW TABLES;

🧠 Modelo Lógico (Resumen de Entidades)

Producto (id_producto, nombre, precio, tipo, categoria)

Ingrediente (id_ingrediente, nombre)

Producto_Ingrediente (relación N:M entre productos e ingredientes)

Adicion (id_adicion, nombre, precio)

Pedido (id_pedido, id_cliente, fecha, tipo_pedido, total)

Pedido_Producto (relación entre pedidos y productos)

Pedido_Adicion (relación entre pedidos y adiciones)

Combo (id_combo, nombre, precio_combo)

Combo_Producto (productos que pertenecen a un combo)

Cliente (id_cliente, nombre, correo, telefono)

##  Consultas SQL Requeridas

A continuación, se presentan las consultas solicitadas con una breve descripción lógica.

#	Consulta	Descripción

1	Productos más vendidos	Cuenta la cantidad total de productos vendidos agrupados por tipo.

2	Total de ingresos por combo	Suma del valor de los combos vendidos.

3	Pedidos para recoger vs comer en el lugar	Compara la cantidad de pedidos por tipo.
