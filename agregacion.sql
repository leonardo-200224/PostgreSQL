/*****************************************************************************************
    PRÁCTICA COMPLETA POSTGRESQL
    PARTE 5.1 - GROUP BY Y FUNCIONES DE AGREGACIÓN

    Aprenderás:

    ✔ GROUP BY
    ✔ COUNT()
    ✔ SUM()
    ✔ AVG()
    ✔ MAX()
    ✔ MIN()
    ✔ COUNT(DISTINCT)

******************************************************************************************/

------------------------------------------------------------------------------------------
-- ¿QUÉ ES GROUP BY?
------------------------------------------------------------------------------------------

-- GROUP BY agrupa registros que tienen el mismo valor en una columna.

-- Ejemplo:
-- Contar cuántos productos existen por categoría.

------------------------------------------------------------------------------------------
-- EJEMPLO 1
------------------------------------------------------------------------------------------

SELECT

id_categoria,

COUNT(*)

FROM productos

GROUP BY id_categoria;

------------------------------------------------------------------------------------------
-- EJEMPLO 2
-- Cantidad de productos por categoría (mostrando el nombre).
------------------------------------------------------------------------------------------

SELECT

c.nombre,

COUNT(*)

FROM categorias c

INNER JOIN productos p

ON c.id_categoria=p.id_categoria

GROUP BY c.nombre;

------------------------------------------------------------------------------------------
-- EJEMPLO 3
-- Total de productos vendidos.
------------------------------------------------------------------------------------------

SELECT

SUM(cantidad)

FROM detalle_ventas;

------------------------------------------------------------------------------------------
-- EJEMPLO 4
-- Total vendido por producto.
------------------------------------------------------------------------------------------

SELECT

p.nombre,

SUM(d.cantidad)

FROM productos p

INNER JOIN detalle_ventas d

ON p.id_producto=d.id_producto

GROUP BY p.nombre;

------------------------------------------------------------------------------------------
-- EJEMPLO 5
-- Promedio de precios.
------------------------------------------------------------------------------------------

SELECT

AVG(precio)

FROM productos;

------------------------------------------------------------------------------------------
-- EJEMPLO 6
-- Promedio por categoría.
------------------------------------------------------------------------------------------

SELECT

c.nombre,

AVG(p.precio)

FROM categorias c

INNER JOIN productos p

ON c.id_categoria=p.id_categoria

GROUP BY c.nombre;

------------------------------------------------------------------------------------------
-- EJEMPLO 7
-- Producto más caro.
------------------------------------------------------------------------------------------

SELECT

MAX(precio)

FROM productos;

------------------------------------------------------------------------------------------
-- EJEMPLO 8
-- Producto más barato.
------------------------------------------------------------------------------------------

SELECT

MIN(precio)

FROM productos;

------------------------------------------------------------------------------------------
-- EJEMPLO 9
-- Producto más caro por categoría.
------------------------------------------------------------------------------------------

SELECT

c.nombre,

MAX(p.precio)

FROM categorias c

INNER JOIN productos p

ON c.id_categoria=p.id_categoria

GROUP BY c.nombre;

------------------------------------------------------------------------------------------
-- EJEMPLO 10
-- Producto más barato por categoría.
------------------------------------------------------------------------------------------

SELECT

c.nombre,

MIN(p.precio)

FROM categorias c

INNER JOIN productos p

ON c.id_categoria=p.id_categoria

GROUP BY c.nombre;

------------------------------------------------------------------------------------------
-- EJEMPLO 11
-- Total vendido por cliente.
------------------------------------------------------------------------------------------

SELECT

c.nombre,

SUM(v.total)

FROM clientes c

INNER JOIN ventas v

ON c.id_cliente=v.id_cliente

GROUP BY c.nombre;

------------------------------------------------------------------------------------------
-- EJEMPLO 12
-- Total vendido por empleado.
------------------------------------------------------------------------------------------

SELECT

e.nombre,

SUM(v.total)

FROM empleados e

INNER JOIN ventas v

ON e.id_empleado=v.id_empleado

GROUP BY e.nombre;

------------------------------------------------------------------------------------------
-- EJEMPLO 13
-- Número de ventas por empleado.
------------------------------------------------------------------------------------------

SELECT

e.nombre,

COUNT(v.id_venta)

FROM empleados e

LEFT JOIN ventas v

ON e.id_empleado=v.id_empleado

GROUP BY e.nombre;

------------------------------------------------------------------------------------------
-- EJEMPLO 14
-- Número de ventas por cliente.
------------------------------------------------------------------------------------------

SELECT

c.nombre,

COUNT(v.id_venta)

FROM clientes c

LEFT JOIN ventas v

ON c.id_cliente=v.id_cliente

GROUP BY c.nombre;

------------------------------------------------------------------------------------------
-- EJEMPLO 15
-- Número de productos por proveedor.
------------------------------------------------------------------------------------------

SELECT

pr.nombre,

COUNT(p.id_producto)

FROM proveedores pr

LEFT JOIN productos p

ON pr.id_proveedor=p.id_proveedor

GROUP BY pr.nombre;

------------------------------------------------------------------------------------------
-- EJEMPLO 16
-- Stock total por categoría.
------------------------------------------------------------------------------------------

SELECT

c.nombre,

SUM(p.stock)

FROM categorias c

INNER JOIN productos p

ON c.id_categoria=p.id_categoria

GROUP BY c.nombre;

------------------------------------------------------------------------------------------
-- EJEMPLO 17
-- Promedio de salario.
------------------------------------------------------------------------------------------

SELECT

AVG(salario)

FROM empleados;

------------------------------------------------------------------------------------------
-- EJEMPLO 18
-- Salario máximo.
------------------------------------------------------------------------------------------

SELECT

MAX(salario)

FROM empleados;

------------------------------------------------------------------------------------------
-- EJEMPLO 19
-- Salario mínimo.
------------------------------------------------------------------------------------------

SELECT

MIN(salario)

FROM empleados;

------------------------------------------------------------------------------------------
-- EJEMPLO 20
-- Cantidad de ciudades diferentes.
------------------------------------------------------------------------------------------

SELECT

COUNT(DISTINCT ciudad)

FROM clientes;

------------------------------------------------------------------------------------------
-- EJERCICIOS TIPO EXAMEN
------------------------------------------------------------------------------------------

-- 1. Contar clientes.

SELECT COUNT(*)
FROM clientes;

--------------------------------------------------------

-- 2. Contar productos.

SELECT COUNT(*)
FROM productos;

--------------------------------------------------------

-- 3. Contar ventas.

SELECT COUNT(*)
FROM ventas;

--------------------------------------------------------

-- 4. Sumar todos los precios.

SELECT SUM(precio)
FROM productos;

--------------------------------------------------------

-- 5. Precio promedio.

SELECT AVG(precio)
FROM productos;

--------------------------------------------------------

-- 6. Precio máximo.

SELECT MAX(precio)
FROM productos;

--------------------------------------------------------

-- 7. Precio mínimo.

SELECT MIN(precio)
FROM productos;

--------------------------------------------------------

-- 8. Total de ventas por cliente.

SELECT

c.nombre,

SUM(v.total)

FROM clientes c

INNER JOIN ventas v

ON c.id_cliente=v.id_cliente

GROUP BY c.nombre;

--------------------------------------------------------

-- 9. Total de ventas por empleado.

SELECT

e.nombre,

SUM(v.total)

FROM empleados e

INNER JOIN ventas v

ON e.id_empleado=v.id_empleado

GROUP BY e.nombre;

--------------------------------------------------------

-- 10. Cantidad de productos por categoría.

SELECT

c.nombre,

COUNT(p.id_producto)

FROM categorias c

LEFT JOIN productos p

ON c.id_categoria=p.id_categoria

GROUP BY c.nombre;

/*****************************************************************************************

RESUMEN

COUNT()  -> Cuenta registros.

SUM()    -> Suma valores.

AVG()    -> Calcula promedio.

MAX()    -> Obtiene el valor máximo.

MIN()    -> Obtiene el valor mínimo.

GROUP BY -> Agrupa registros.

******************************************************************************************/

/*****************************************************************************************
    PRÁCTICA COMPLETA POSTGRESQL
    PARTE 5.2 - HAVING Y CONSULTAS AVANZADAS

    Aprenderás:

    ✔ HAVING
    ✔ GROUP BY + HAVING
    ✔ Funciones de agregación con JOIN
    ✔ Consultas tipo examen

******************************************************************************************/

------------------------------------------------------------------------------------------
-- ¿QUÉ ES HAVING?
------------------------------------------------------------------------------------------

-- WHERE filtra filas antes de agrupar.
-- HAVING filtra grupos después del GROUP BY.

------------------------------------------------------------------------------------------
-- EJEMPLO 1
-- Mostrar categorías con más de 1 producto.
------------------------------------------------------------------------------------------

SELECT

c.nombre,

COUNT(p.id_producto) AS cantidad

FROM categorias c

INNER JOIN productos p

ON c.id_categoria = p.id_categoria

GROUP BY c.nombre

HAVING COUNT(p.id_producto) > 1;

------------------------------------------------------------------------------------------
-- EJEMPLO 2
-- Clientes con más de una compra.
------------------------------------------------------------------------------------------

SELECT

c.nombre,

COUNT(v.id_venta) AS compras

FROM clientes c

INNER JOIN ventas v

ON c.id_cliente = v.id_cliente

GROUP BY c.nombre

HAVING COUNT(v.id_venta) > 1;

------------------------------------------------------------------------------------------
-- EJEMPLO 3
-- Empleados con ventas superiores a 5.000.000.
------------------------------------------------------------------------------------------

SELECT

e.nombre,

SUM(v.total) AS total_vendido

FROM empleados e

INNER JOIN ventas v

ON e.id_empleado = v.id_empleado

GROUP BY e.nombre

HAVING SUM(v.total) > 5000000;

------------------------------------------------------------------------------------------
-- EJEMPLO 4
-- Categorías con stock mayor a 20.
------------------------------------------------------------------------------------------

SELECT

c.nombre,

SUM(p.stock) AS stock_total

FROM categorias c

INNER JOIN productos p

ON c.id_categoria = p.id_categoria

GROUP BY c.nombre

HAVING SUM(p.stock) > 20;

------------------------------------------------------------------------------------------
-- EJEMPLO 5
-- Productos vendidos más de una vez.
------------------------------------------------------------------------------------------

SELECT

p.nombre,

SUM(d.cantidad) AS cantidad_vendida

FROM productos p

INNER JOIN detalle_ventas d

ON p.id_producto = d.id_producto

GROUP BY p.nombre

HAVING SUM(d.cantidad) > 1;

------------------------------------------------------------------------------------------
-- EJEMPLO 6
-- Proveedores con más de un producto.
------------------------------------------------------------------------------------------

SELECT

pr.nombre,

COUNT(p.id_producto)

FROM proveedores pr

INNER JOIN productos p

ON pr.id_proveedor = p.id_proveedor

GROUP BY pr.nombre

HAVING COUNT(p.id_producto) > 1;

------------------------------------------------------------------------------------------
-- EJEMPLO 7
-- Promedio de precio por categoría mayor a 1.000.000.
------------------------------------------------------------------------------------------

SELECT

c.nombre,

AVG(p.precio)

FROM categorias c

INNER JOIN productos p

ON c.id_categoria = p.id_categoria

GROUP BY c.nombre

HAVING AVG(p.precio) > 1000000;

------------------------------------------------------------------------------------------
-- EJEMPLO 8
-- Empleados con más de una venta.
------------------------------------------------------------------------------------------

SELECT

e.nombre,

COUNT(v.id_venta)

FROM empleados e

INNER JOIN ventas v

ON e.id_empleado = v.id_empleado

GROUP BY e.nombre

HAVING COUNT(v.id_venta) > 1;

------------------------------------------------------------------------------------------
-- EJEMPLO 9
-- Clientes cuyo total comprado supera los 3 millones.
------------------------------------------------------------------------------------------

SELECT

c.nombre,

SUM(v.total)

FROM clientes c

INNER JOIN ventas v

ON c.id_cliente = v.id_cliente

GROUP BY c.nombre

HAVING SUM(v.total) > 3000000;

------------------------------------------------------------------------------------------
-- EJEMPLO 10
-- Categorías con al menos dos productos.
------------------------------------------------------------------------------------------

SELECT

c.nombre,

COUNT(*)

FROM categorias c

INNER JOIN productos p

ON c.id_categoria = p.id_categoria

GROUP BY c.nombre

HAVING COUNT(*) >= 2;

------------------------------------------------------------------------------------------
-- EJERCICIOS TIPO EXAMEN
------------------------------------------------------------------------------------------

-- 1. Mostrar las categorías con más de un producto.

SELECT
c.nombre,
COUNT(p.id_producto)

FROM categorias c

INNER JOIN productos p
ON c.id_categoria = p.id_categoria

GROUP BY c.nombre

HAVING COUNT(p.id_producto) > 1;

----------------------------------------------------------

-- 2. Mostrar empleados con ventas mayores a 2 millones.

SELECT
e.nombre,
SUM(v.total)

FROM empleados e

INNER JOIN ventas v
ON e.id_empleado = v.id_empleado

GROUP BY e.nombre

HAVING SUM(v.total) > 2000000;

----------------------------------------------------------

-- 3. Mostrar clientes con dos o más compras.

SELECT
c.nombre,
COUNT(v.id_venta)

FROM clientes c

INNER JOIN ventas v
ON c.id_cliente = v.id_cliente

GROUP BY c.nombre

HAVING COUNT(v.id_venta) >= 2;

----------------------------------------------------------

-- 4. Mostrar proveedores con más de un producto.

SELECT
pr.nombre,
COUNT(p.id_producto)

FROM proveedores pr

INNER JOIN productos p
ON pr.id_proveedor = p.id_proveedor

GROUP BY pr.nombre

HAVING COUNT(p.id_producto) > 1;

----------------------------------------------------------

-- 5. Mostrar categorías cuyo promedio de precio sea mayor a 2 millones.

SELECT
c.nombre,
AVG(p.precio)

FROM categorias c

INNER JOIN productos p
ON c.id_categoria = p.id_categoria

GROUP BY c.nombre

HAVING AVG(p.precio) > 2000000;

----------------------------------------------------------

-- 6. Mostrar el total vendido por cada cliente ordenado de mayor a menor.

SELECT

c.nombre,

SUM(v.total) AS total_comprado

FROM clientes c

INNER JOIN ventas v

ON c.id_cliente = v.id_cliente

GROUP BY c.nombre

ORDER BY total_comprado DESC;

----------------------------------------------------------

-- 7. Mostrar el total vendido por cada empleado.

SELECT

e.nombre,

SUM(v.total) AS total_vendido

FROM empleados e

INNER JOIN ventas v

ON e.id_empleado = v.id_empleado

GROUP BY e.nombre

ORDER BY total_vendido DESC;

----------------------------------------------------------

-- 8. Mostrar el producto más vendido.

SELECT

p.nombre,

SUM(d.cantidad) AS cantidad

FROM productos p

INNER JOIN detalle_ventas d

ON p.id_producto = d.id_producto

GROUP BY p.nombre

ORDER BY cantidad DESC;

----------------------------------------------------------

-- 9. Mostrar el cliente que más ha gastado.

SELECT

c.nombre,

SUM(v.total) AS total

FROM clientes c

INNER JOIN ventas v

ON c.id_cliente = v.id_cliente

GROUP BY c.nombre

ORDER BY total DESC;

----------------------------------------------------------

-- 10. Mostrar la categoría con mayor stock.

SELECT

c.nombre,

SUM(p.stock) AS stock

FROM categorias c

INNER JOIN productos p

ON c.id_categoria = p.id_categoria

GROUP BY c.nombre

ORDER BY stock DESC;

/*****************************************************************************************

DIFERENCIA ENTRE WHERE Y HAVING

WHERE

✔ Filtra registros antes del GROUP BY.

Ejemplo:

SELECT *
FROM productos
WHERE precio > 1000000;

--------------------------------------------

HAVING

✔ Filtra grupos después del GROUP BY.

Ejemplo:

SELECT id_categoria, COUNT(*)
FROM productos
GROUP BY id_categoria
HAVING COUNT(*) > 2;

*****************************************************************************************

FIN PARTE 5

Ya dominas:

✔ GROUP BY
✔ HAVING
✔ COUNT
✔ SUM
✔ AVG
✔ MAX
✔ MIN
✔ COUNT(DISTINCT)
✔ GROUP BY con JOIN
✔ HAVING con JOIN
✔ ORDER BY sobre funciones de agregación

La siguiente será la PARTE 6, donde veremos:

✔ Subconsultas
✔ EXISTS
✔ NOT EXISTS
✔ ANY
✔ ALL
✔ CREATE VIEW
✔ CREATE INDEX
✔ ALTER TABLE
✔ UPDATE
✔ DELETE
✔ DROP
✔ Consultas tipo examen avanzadas

*****************************************************************************************/
