/*****************************************************************************************
    PRÁCTICA COMPLETA POSTGRESQL
    PARTE 6.1 - SUBCONSULTAS, EXISTS, ANY Y ALL
******************************************************************************************/

------------------------------------------------------------------------------------------
-- ¿QUÉ ES UNA SUBCONSULTA?
------------------------------------------------------------------------------------------

-- Es una consulta dentro de otra consulta.

------------------------------------------------------------------------------------------
-- EJEMPLO 1
-- Mostrar el producto más caro.
------------------------------------------------------------------------------------------

SELECT *
FROM productos
WHERE precio = (
    SELECT MAX(precio)
    FROM productos
);

------------------------------------------------------------------------------------------
-- EJEMPLO 2
-- Mostrar el producto más barato.
------------------------------------------------------------------------------------------

SELECT *
FROM productos
WHERE precio = (
    SELECT MIN(precio)
    FROM productos
);

------------------------------------------------------------------------------------------
-- EJEMPLO 3
-- Mostrar productos con precio superior al promedio.
------------------------------------------------------------------------------------------

SELECT *
FROM productos
WHERE precio > (
    SELECT AVG(precio)
    FROM productos
);

------------------------------------------------------------------------------------------
-- EJEMPLO 4
-- Clientes que han realizado compras.
------------------------------------------------------------------------------------------

SELECT *
FROM clientes
WHERE id_cliente IN (
    SELECT id_cliente
    FROM ventas
);

------------------------------------------------------------------------------------------
-- EJEMPLO 5
-- Clientes que nunca han comprado.
------------------------------------------------------------------------------------------

SELECT *
FROM clientes
WHERE id_cliente NOT IN (
    SELECT id_cliente
    FROM ventas
);

------------------------------------------------------------------------------------------
-- EXISTS
------------------------------------------------------------------------------------------

-- Devuelve TRUE si la subconsulta encuentra registros.

------------------------------------------------------------------------------------------
-- EJEMPLO 6
------------------------------------------------------------------------------------------

SELECT *

FROM clientes c

WHERE EXISTS (

    SELECT 1

    FROM ventas v

    WHERE v.id_cliente = c.id_cliente

);

------------------------------------------------------------------------------------------
-- NOT EXISTS
------------------------------------------------------------------------------------------

SELECT *

FROM clientes c

WHERE NOT EXISTS (

    SELECT 1

    FROM ventas v

    WHERE v.id_cliente = c.id_cliente

);

------------------------------------------------------------------------------------------
-- ANY
------------------------------------------------------------------------------------------

-- Devuelve registros que cumplen la condición con AL MENOS
-- uno de los valores devueltos.

------------------------------------------------------------------------------------------
-- EJEMPLO 7
------------------------------------------------------------------------------------------

SELECT *

FROM productos

WHERE precio >

ANY (

    SELECT precio

    FROM productos

    WHERE id_categoria = 2

);

------------------------------------------------------------------------------------------
-- ALL
------------------------------------------------------------------------------------------

-- Devuelve registros que cumplen la condición con TODOS
-- los valores.

------------------------------------------------------------------------------------------
-- EJEMPLO 8
------------------------------------------------------------------------------------------

SELECT *

FROM productos

WHERE precio >

ALL (

    SELECT precio

    FROM productos

    WHERE id_categoria = 3

);

------------------------------------------------------------------------------------------
-- SUBCONSULTA EN FROM
------------------------------------------------------------------------------------------

SELECT *

FROM (

    SELECT
        nombre,
        precio
    FROM productos

) AS lista_productos;

------------------------------------------------------------------------------------------
-- SUBCONSULTA EN SELECT
------------------------------------------------------------------------------------------

SELECT

nombre,

precio,

(
    SELECT AVG(precio)
    FROM productos
) AS promedio_general

FROM productos;

------------------------------------------------------------------------------------------
-- EJERCICIOS TIPO EXAMEN
------------------------------------------------------------------------------------------

-- 1. Mostrar el empleado con mayor salario.

SELECT *

FROM empleados

WHERE salario = (

    SELECT MAX(salario)

    FROM empleados

);

------------------------------------------------------------

-- 2. Mostrar el empleado con menor salario.

SELECT *

FROM empleados

WHERE salario = (

    SELECT MIN(salario)

    FROM empleados

);

------------------------------------------------------------

-- 3. Mostrar clientes que hicieron compras.

SELECT *

FROM clientes

WHERE EXISTS (

    SELECT 1

    FROM ventas

    WHERE ventas.id_cliente = clientes.id_cliente

);

------------------------------------------------------------

-- 4. Mostrar clientes sin compras.

SELECT *

FROM clientes

WHERE NOT EXISTS (

    SELECT 1

    FROM ventas

    WHERE ventas.id_cliente = clientes.id_cliente

);

------------------------------------------------------------

-- 5. Mostrar productos cuyo precio sea mayor
-- al promedio.

SELECT *

FROM productos

WHERE precio >

(

SELECT AVG(precio)

FROM productos

);

------------------------------------------------------------

-- 6. Mostrar productos con el precio máximo.

SELECT *

FROM productos

WHERE precio=(

SELECT MAX(precio)

FROM productos

);

------------------------------------------------------------

-- 7. Mostrar productos con el precio mínimo.

SELECT *

FROM productos

WHERE precio=(

SELECT MIN(precio)

FROM productos

);

------------------------------------------------------------

-- 8. Mostrar clientes cuyo total comprado
-- sea mayor al promedio de ventas.

SELECT
c.nombre,
SUM(v.total) AS total_comprado

FROM clientes c

INNER JOIN ventas v

ON c.id_cliente = v.id_cliente

GROUP BY c.nombre

HAVING SUM(v.total) >

(
SELECT AVG(total)
FROM ventas
);

------------------------------------------------------------

-- 9. Mostrar productos más caros que cualquier
-- producto de la categoría 2.

SELECT *

FROM productos

WHERE precio >

ANY (

SELECT precio

FROM productos

WHERE id_categoria=2

);

------------------------------------------------------------

-- 10. Mostrar productos más caros que TODOS
-- los productos de la categoría 3.

SELECT *

FROM productos

WHERE precio >

ALL (

SELECT precio

FROM productos

WHERE id_categoria=3

);

/*****************************************************************************************

RESUMEN

IN          → Compara con una lista.

NOT IN      → Excluye una lista.

EXISTS      → Verifica si existen registros.

NOT EXISTS  → Verifica si NO existen registros.

ANY         → Al menos uno cumple.

ALL         → Debe cumplir con todos.

Subconsulta → Consulta dentro de otra consulta.

******************************************************************************************/

/*****************************************************************************************
    PRÁCTICA COMPLETA POSTGRESQL
    PARTE 6.2 - VIEW, INDEX, ALTER, UPDATE, DELETE, DROP
******************************************************************************************/

------------------------------------------------------------------------------------------
-- CREATE VIEW
------------------------------------------------------------------------------------------

-- Una VIEW (vista) guarda una consulta como si fuera una tabla virtual.

CREATE VIEW vista_productos AS

SELECT

p.id_producto,
p.nombre,
p.precio,
c.nombre AS categoria

FROM productos p

INNER JOIN categorias c

ON p.id_categoria = c.id_categoria;

-------------------------------------------------------

-- Consultar la vista.

SELECT *
FROM vista_productos;

------------------------------------------------------------------------------------------
-- CREATE INDEX
------------------------------------------------------------------------------------------

-- Los índices aceleran las búsquedas.

CREATE INDEX idx_producto_nombre
ON productos(nombre);

-------------------------------------------------------

CREATE INDEX idx_cliente_ciudad
ON clientes(ciudad);

-------------------------------------------------------

CREATE INDEX idx_venta_fecha
ON ventas(fecha);

------------------------------------------------------------------------------------------
-- ALTER TABLE
------------------------------------------------------------------------------------------

-- Agregar una columna.

ALTER TABLE clientes

ADD COLUMN telefono VARCHAR(20);

-------------------------------------------------------

-- Cambiar nombre de columna.

ALTER TABLE clientes

RENAME COLUMN telefono TO celular;

-------------------------------------------------------

-- Cambiar tipo de dato.

ALTER TABLE clientes

ALTER COLUMN celular TYPE VARCHAR(30);

-------------------------------------------------------

-- Eliminar una columna.

ALTER TABLE clientes

DROP COLUMN celular;

------------------------------------------------------------------------------------------
-- UPDATE
------------------------------------------------------------------------------------------

-- Actualizar un registro.

UPDATE productos

SET precio = 1800000

WHERE id_producto = 1;

-------------------------------------------------------

-- Actualizar varios campos.

UPDATE clientes

SET

ciudad = 'Barranquilla',

correo = 'nuevo@email.com'

WHERE id_cliente = 2;

-------------------------------------------------------

-- Aumentar precio un 10%.

UPDATE productos

SET precio = precio * 1.10;

-------------------------------------------------------

-- Reducir stock.

UPDATE productos

SET stock = stock - 1

WHERE id_producto = 5;

------------------------------------------------------------------------------------------
-- DELETE
------------------------------------------------------------------------------------------

-- Eliminar un registro.

DELETE FROM productos

WHERE id_producto = 10;

-------------------------------------------------------

-- Eliminar ventas anteriores a una fecha.

DELETE FROM ventas

WHERE fecha < '2025-01-01';

-------------------------------------------------------

-- Eliminar clientes sin compras.

DELETE FROM clientes

WHERE id_cliente NOT IN (

SELECT id_cliente

FROM ventas

);

------------------------------------------------------------------------------------------
-- TRUNCATE
------------------------------------------------------------------------------------------

-- Borra todos los registros.

TRUNCATE TABLE detalle_ventas;

-------------------------------------------------------

TRUNCATE TABLE ventas RESTART IDENTITY CASCADE;

------------------------------------------------------------------------------------------
-- DROP
------------------------------------------------------------------------------------------

-- Eliminar vista.

DROP VIEW vista_productos;

-------------------------------------------------------

-- Eliminar índice.

DROP INDEX idx_producto_nombre;

-------------------------------------------------------

-- Eliminar tabla.

DROP TABLE promociones;

------------------------------------------------------------------------------------------
-- EJERCICIOS TIPO EXAMEN
------------------------------------------------------------------------------------------

-- 1. Crear una vista de clientes.

CREATE VIEW vista_clientes AS

SELECT

id_cliente,
nombre,
apellido,
ciudad

FROM clientes;

-------------------------------------------------------

-- 2. Crear índice sobre el correo.

CREATE INDEX idx_correo

ON clientes(correo);

-------------------------------------------------------

-- 3. Cambiar el nombre de una columna.

ALTER TABLE empleados

RENAME COLUMN cargo TO puesto;

-------------------------------------------------------

-- 4. Agregar una columna.

ALTER TABLE empleados

ADD COLUMN fecha_ingreso DATE;

-------------------------------------------------------

-- 5. Actualizar salario.

UPDATE empleados

SET salario = salario * 1.08;

-------------------------------------------------------

-- 6. Eliminar empleados sin ventas.

DELETE FROM empleados

WHERE id_empleado NOT IN (

SELECT id_empleado

FROM ventas

);

-------------------------------------------------------

-- 7. Vaciar una tabla.

TRUNCATE TABLE auditoria;

-------------------------------------------------------

-- 8. Eliminar una vista.

DROP VIEW vista_clientes;

-------------------------------------------------------

-- 9. Crear índice por apellido.

CREATE INDEX idx_apellido

ON clientes(apellido);

-------------------------------------------------------

-- 10. Eliminar una tabla.

DROP TABLE auditoria;

/*****************************************************************************************
                COMANDOS MÁS IMPORTANTES DEL EXAMEN
******************************************************************************************/

-- Crear base de datos
CREATE DATABASE tienda;

-- Conectarse
\c tienda

-- Crear tabla
CREATE TABLE ejemplo (

id SERIAL PRIMARY KEY,

nombre VARCHAR(100)

);

-- Insertar
INSERT INTO ejemplo(nombre)

VALUES ('Leonardo');

-- Consultar
SELECT * FROM ejemplo;

-- Actualizar
UPDATE ejemplo

SET nombre='Juan'

WHERE id=1;

-- Eliminar registro
DELETE FROM ejemplo

WHERE id=1;

-- Vaciar tabla
TRUNCATE TABLE ejemplo;

-- Eliminar tabla
DROP TABLE ejemplo;

-- Eliminar base de datos
DROP DATABASE tienda;

/*****************************************************************************************
                ORDEN LÓGICO PARA RESOLVER UN EXAMEN

1. CREATE DATABASE

2. CREATE TABLE

3. PRIMARY KEY

4. FOREIGN KEY

5. INSERT INTO

6. SELECT

7. WHERE

8. ORDER BY

9. GROUP BY

10. HAVING

11. INNER JOIN

12. LEFT JOIN

13. RIGHT JOIN

14. FULL OUTER JOIN

15. SUBCONSULTAS

16. CREATE VIEW

17. CREATE INDEX

18. ALTER TABLE

19. UPDATE

20. DELETE

21. TRUNCATE

22. DROP

*****************************************************************************************/