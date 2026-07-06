/*****************************************************************************************
    PRÁCTICA COMPLETA DE POSTGRESQL
    PARTE 2 - INSERTAR DATOS

    En esta parte aprenderás:
    ✔ INSERT INTO
    ✔ INSERT con múltiples registros
    ✔ Uso de claves foráneas
******************************************************************************************/

----------------------------------------------------
-- INSERTAR ROLES
----------------------------------------------------

INSERT INTO roles(nombre)
VALUES
('Administrador'),
('Vendedor'),
('Supervisor');

----------------------------------------------------
-- INSERTAR USUARIOS
----------------------------------------------------

INSERT INTO usuarios(usuario, contraseña, id_rol)
VALUES
('admin','123456',1),
('juan','juan123',2),
('maria','maria123',2),
('pedro','pedro123',3);

----------------------------------------------------
-- INSERTAR CLIENTES
----------------------------------------------------

INSERT INTO clientes
(nombre, apellido, correo, telefono, ciudad)
VALUES
('Juan','Pérez','juan@gmail.com','3001111111','Barranquilla'),
('María','Gómez','maria@gmail.com','3002222222','Soledad'),
('Carlos','Rodríguez','carlos@gmail.com','3003333333','Cartagena'),
('Laura','Martínez','laura@gmail.com','3004444444','Santa Marta'),
('Andrés','Torres','andres@gmail.com','3005555555','Barranquilla'),
('Sofía','Ramírez','sofia@gmail.com','3006666666','Valledupar'),
('Camilo','Moreno','camilo@gmail.com','3007777777','Montería'),
('Valentina','Ruiz','vale@gmail.com','3008888888','Sincelejo'),
('Miguel','Castro','miguel@gmail.com','3009999999','Barranquilla'),
('Paula','López','paula@gmail.com','3010000000','Cartagena');

----------------------------------------------------
-- INSERTAR EMPLEADOS
----------------------------------------------------

INSERT INTO empleados
(nombre, apellido, cargo, salario)
VALUES
('Pedro','López','Administrador',4500000),
('Ana','Martínez','Vendedor',2200000),
('Luis','Torres','Vendedor',2100000),
('Daniel','Gómez','Supervisor',3500000);

----------------------------------------------------
-- INSERTAR CATEGORÍAS
----------------------------------------------------

INSERT INTO categorias(nombre, descripcion)
VALUES
('Computadores','Equipos de escritorio y portátiles'),
('Celulares','Teléfonos inteligentes'),
('Accesorios','Accesorios tecnológicos'),
('Tablets','Tabletas electrónicas'),
('Audio','Audífonos y parlantes');

----------------------------------------------------
-- INSERTAR PROVEEDORES
----------------------------------------------------

INSERT INTO proveedores
(nombre, telefono, correo, ciudad)
VALUES
('Tech Import','3201111111','tech@gmail.com','Bogotá'),
('Digital World','3202222222','digital@gmail.com','Medellín'),
('Global Store','3203333333','global@gmail.com','Cali'),
('Electro SAS','3204444444','electro@gmail.com','Barranquilla');

----------------------------------------------------
-- INSERTAR MÉTODOS DE PAGO
----------------------------------------------------

INSERT INTO metodos_pago(nombre)
VALUES
('Efectivo'),
('Tarjeta Débito'),
('Tarjeta Crédito'),
('Transferencia'),
('Nequi');

----------------------------------------------------
-- INSERTAR PRODUCTOS
----------------------------------------------------

INSERT INTO productos
(nombre, descripcion, precio, stock, id_categoria, id_proveedor)
VALUES
('Portátil Lenovo','Core i5',3500000,8,1,1),
('Portátil ASUS','Core i7',4800000,6,1,1),
('iPhone 15','128 GB',6200000,5,2,2),
('Samsung S25','256 GB',4500000,9,2,2),
('Mouse Logitech','Inalámbrico',90000,30,3,3),
('Teclado Redragon','Mecánico',220000,20,3,3),
('Monitor LG','27 pulgadas',980000,12,1,4),
('Tablet Samsung','10 pulgadas',1600000,8,4,2),
('AirPods','Bluetooth',850000,15,5,2),
('Parlante JBL','Portátil',430000,18,5,4);

----------------------------------------------------
-- INSERTAR PROMOCIONES
----------------------------------------------------

INSERT INTO promociones(nombre, descuento)
VALUES
('Black Friday',30),
('Navidad',20),
('Regreso a clases',15);

----------------------------------------------------
-- RELACIÓN PRODUCTOS - PROMOCIONES
----------------------------------------------------

INSERT INTO productos_promociones
VALUES
(1,1),
(2,1),
(3,2),
(5,3),
(8,3);

----------------------------------------------------
-- INSERTAR VENTAS
----------------------------------------------------

INSERT INTO ventas
(total,id_cliente,id_empleado,id_metodo)
VALUES
(3680000,1,2,2),
(6200000,2,3,3),
(430000,3,2,1),
(1690000,4,2,5),
(980000,5,3,4);

----------------------------------------------------
-- INSERTAR DETALLE DE VENTAS
----------------------------------------------------

INSERT INTO detalle_ventas
(cantidad,precio_unitario,subtotal,id_venta,id_producto)
VALUES

(1,3500000,3500000,1,1),

(2,90000,180000,1,5),

(1,6200000,6200000,2,3),

(1,430000,430000,3,10),

(1,1600000,1600000,4,8),

(1,90000,90000,4,5),

(1,980000,980000,5,7);

----------------------------------------------------
-- VERIFICAR LOS DATOS
----------------------------------------------------

SELECT * FROM clientes;

SELECT * FROM empleados;

SELECT * FROM categorias;

SELECT * FROM proveedores;

SELECT * FROM productos;

SELECT * FROM ventas;

SELECT * FROM detalle_ventas;

SELECT * FROM usuarios;

SELECT * FROM promociones;

SELECT * FROM productos_promociones;

----------------------------------------------------
-- CONTAR REGISTROS DE CADA TABLA
----------------------------------------------------

SELECT COUNT(*) AS clientes FROM clientes;

SELECT COUNT(*) AS empleados FROM empleados;

SELECT COUNT(*) AS categorias FROM categorias;

SELECT COUNT(*) AS productos FROM productos;

SELECT COUNT(*) AS ventas FROM ventas;

SELECT COUNT(*) AS detalle FROM detalle_ventas;

SELECT COUNT(*) AS usuarios FROM usuarios;

SELECT COUNT(*) AS promociones FROM promociones;

/*****************************************************************************************
                FIN PARTE 2
******************************************************************************************

Ya tienes una base de datos completamente poblada para practicar.

En la PARTE 3 veremos:

✔ SELECT
✔ WHERE
✔ DISTINCT
✔ ORDER BY
✔ LIMIT
✔ LIKE
✔ ILIKE
✔ BETWEEN
✔ IN
✔ IS NULL
✔ Alias (AS)
✔ Operadores matemáticos
✔ CONCAT
✔ Funciones de texto
✔ Funciones de fecha
✔ CASE
✔ Más de 60 consultas de práctica.
******************************************************************************************/