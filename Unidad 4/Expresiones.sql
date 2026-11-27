-- ===============================================================================
-- Script SQL de creación de una base de datos de prueba
-- Asignatura : Bases de Datos Estructuradas
-- Profesor : Patricio Briones Bonvallet
-- Inacap : Temuco
-- Las tablas están construidas con fines didácticos (no optimizadas técnicamente)
-- Todos los datos son ficticios y solo con fines académicos
-- ===============================================================================

DROP DATABASE IF EXISTS expresionesCondicionales;
CREATE DATABASE expresionesCondicionales;
USE expresionesCondicionales;

CREATE TABLE t_cliente
    (
    id INT,
    nombre VARCHAR (100),
    total_compras INT
    );

CREATE TABLE t_empleado
    (
    nombre VARCHAR (100),
    sueldo INT,
    antiguedad_anios INT,
    departamento VARCHAR (50)
    );

CREATE TABLE t_inventario
    (
    producto VARCHAR(50),
    cantidad INT,
    precio DECIMAL(10,2)
    );

CREATE TABLE t_personal
    (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    ciudad VARCHAR(50),
    salario INT,
    departamento VARCHAR(50),
    fecharegistro DATE
    );

CREATE TABLE t_producto
    (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombreproducto VARCHAR(50) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    fechacreacion DATETIME
    );

CREATE TABLE t_ropa
    (
    nombre VARCHAR(50) NOT NULL,
    talla CHAR(1)
    );

CREATE TABLE t_usuario
    (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    celular VARCHAR(15)
    );

INSERT INTO t_cliente VALUES
    (1, 'Heriberto Fuenzalida', NULL),
    (2, 'Iván Guzmán', 12000),
    (3, 'Mabel López', 300000),
    (4, 'Olga Olivares', 950000),
    (5, 'Renata Salgado', 1500000);

INSERT INTO t_empleado VALUES
    ('Diego Hernández', 600000, 1, 'Administración'),
    ('Ernesto Ibáñez', 750000, 2, 'Ventas'),
    ('Fernando Jorquera', 1200000, 3, 'Administración'),
    ('Gastón Kramer', 2350000, 4, 'Ventas'),
    ('Hugo López', 1600000, 5, 'Logística'),
    ('Ignacia Manríquez', 1250000, 6, 'Logística'),
    ('Josefina Opazo', 950000, 7, 'Compras');

INSERT INTO t_inventario VALUES
    ('Estufa', 5, 75000),
    ('Sofá', 25, 170000),
    ('Ventilador', 75, 35000),
    ('Lámpara', 120, 17000);

INSERT INTO t_personal (id, nombre, apellido, email, ciudad, salario, departamento, fecharegistro) VALUES
    (34, 'Juan', 'Pérez', NULL, NULL, 350000, 'Ventas', NULL),
    (35, 'María', 'García', NULL, NULL, 650000, NULL, NULL),
    (36, 'Carlos', 'López', NULL, NULL, 680000, NULL, NULL),
    (37, 'Ana', 'Martín', NULL, NULL, NULL, 'Ventas', NULL),
    (5, 'Ana', 'Santos', 'as@gmail.com', 'Temuco', 1500000, 'Gerencia', '2025-08-21');

INSERT INTO t_producto (nombreproducto, precio, stock, fechacreacion) VALUES
    ('Cuaderno', 4725.00, 20, '2025-08-21 00:00:00'),
    ('Lápiz', 2940.00, 0, '2024-09-11 00:00:00'),
    ('Goma', 1260.00, 15, '2023-10-31 00:00:00');

INSERT INTO t_ropa (nombre, talla) VALUES
    ('Camisa', 'S'),
    ('Chaleco', 'M'),
    ('Polera', 'L'),
    ('Polerón', ''),
    ('Camisa', 'L');

INSERT INTO t_usuario (nombre, email, celular) VALUES
    ('Juan Pedro', 'jp@mail.com', '+57800000001'),
    ('Maximiliano', 'm@mail.com', NULL),
    ('Cristobal', NULL, '+57800000003'),
    ('Estefania', NULL, NULL);

-- IF (condicion, valor_si_verdadero, valor_si_falso)

-- CASE WHEN (condicion1) THEN (valor_si_verdadero) WHEN (condicion2) THEN (valor_si_verdadero) ELSE (valor_si_falso) END

-- IFNULL (valor, valor_si_nulo)

-- NULLIF (valor1, valor2, valor_si_nulo)

-- COALESCE (valor1, valor2, valor3, ..., valor_si_nulo) significa unirse o fusionar

-- WHILE (condicion) DO (instrucciones) END WHILE

SELECT nombreproducto, precio, IF (precio > 3000, 'caro','economico') AS categoria FROM t_producto;

SELECT nombre, case talla when 'S' then 'pequeña' when 'M' then 'mediana' when 'L' then 'grande' else 'Desconocida' end as descripcion_talla from t_ropa;

SELECT apellido, salario, case when salario < 500000 then 'bajo' when salario between 500000 and 1000000 then 'medio' when salario > 1000000 then 'alto' else 'no especificado' end as nivel_salarial from t_personal;

SELECT apellido, ifnull(departamento,'Sin departamento') as contacto from t_personal;

SELECT nombreproducto, NULLIF (PRECIO, 0) AS cantidad_valida from t_producto;

SELECT nombre, COALESCE (email, celular,'Sin contacto') as contacto_disponible from t_usuario;

Select producto, cantidad, precio, case when cantidad < 10 then 'Critico' when cantidad between 10 and 50 then 'Bajo' when cantidad between 51 and 100 then 'Normal' when cantidad > 100 then 'Alto' else 'Desconocido' end as Estado_stock, if (cantidad <= 5, 'URGENTE: REABASTECER', 'OK') as ALERTA from t_inventario;

SELECT nombre, sueldo, antiguedad_anios, departamento, CASE
    WHEN antiguedad_anios < 2 THEN sueldo * 0.05
    WHEN antiguedad_anios BETWEEN 2 AND 5 THEN sueldo * 0.10
    WHEN antiguedad_anios > 5 THEN sueldo * 0.15
    ELSE 0
END AS bono_extra
FROM t_empleado;

Select id, nombre, total_compras, case when total_compras < 20000 then 'Nuevo' when total_compras between 20000 and 500000 then 'Regular' when total_compras between 500000 and 1000000 then 'Premium' when total_compras > 1000000 then 'VIP' else 'Nuevo' end as nivel_cliente from t_cliente;

-- HAVING (condicion) permite filtrar los resultados de un GROUP BY
-- GROUP BY (columna) permite agrupar los resultados de una consulta
-- ORDER BY (columna) permite ordenar los resultados de una consulta
-- COUNT (columna) permite contar el número de registros de una consulta
-- SUM (columna) permite sumar los valores de una columna
-- AVG (columna) permite calcular el promedio de los valores de una columna
