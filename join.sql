/*****************************************************************************************
    PRÁCTICA COMPLETA POSTGRESQL
    PARTE 4.1 - INNER JOIN

    En esta parte aprenderás:

    ✔ INNER JOIN
    ✔ JOIN entre 2 tablas
    ✔ JOIN entre 3 tablas
    ✔ JOIN entre 4 tablas
    ✔ JOIN entre 5 tablas
    ✔ Alias
    ✔ Consultas tipo examen

******************************************************************************************/

------------------------------------------------------------------------------------------
-- ¿QUÉ ES UN INNER JOIN?
------------------------------------------------------------------------------------------

-- Une dos o más tablas mostrando únicamente los registros que tienen relación
-- mediante una clave primaria (PRIMARY KEY) y una clave foránea (FOREIGN KEY).

------------------------------------------------------------------------------------------
-- EJEMPLO 1
-- Mostrar cada venta con el nombre del cliente.
------------------------------------------------------------------------------------------

SELECT

v.id_venta,
v.fecha,
c.nombre,
c.apellido

FROM ventas v

INNER JOIN clientes c

ON v.id_cliente = c.id_cliente;

------------------------------------------------------------------------------------------
-- EJEMPLO 2
-- Mostrar la ciudad del cliente que realizó la venta.
------------------------------------------------------------------------------------------

SELECT

v.id_venta,
c.nombre,
c.ciudad

FROM ventas v

INNER JOIN clientes c

ON c.id_cliente = v.id_cliente;

------------------------------------------------------------------------------------------
-- EJEMPLO 3
-- Mostrar cada venta con el empleado que la atendió.
------------------------------------------------------------------------------------------

SELECT

v.id_venta,

e.nombre,

e.apellido,

e.cargo

FROM ventas v

INNER JOIN empleados e

ON e.id_empleado = v.id_empleado;

------------------------------------------------------------------------------------------
-- EJEMPLO 4
-- Mostrar el método de pago utilizado.
------------------------------------------------------------------------------------------

SELECT

v.id_venta,

m.nombre AS metodo_pago,

v.total

FROM ventas v

INNER JOIN metodos_pago m

ON v.id_metodo = m.id_metodo;

------------------------------------------------------------------------------------------
-- EJEMPLO 5
-- Mostrar productos junto con su categoría.
------------------------------------------------------------------------------------------

SELECT

p.nombre,

p.precio,

c.nombre AS categoria

FROM productos p

INNER JOIN categorias c

ON p.id_categoria = c.id_categoria;

------------------------------------------------------------------------------------------
-- EJEMPLO 6
-- Mostrar productos junto con su proveedor.
------------------------------------------------------------------------------------------

SELECT

p.nombre,

pr.nombre AS proveedor,

p.precio

FROM productos p

INNER JOIN proveedores pr

ON p.id_proveedor = pr.id_proveedor;

------------------------------------------------------------------------------------------
-- EJEMPLO 7
-- Mostrar detalle de ventas con el producto vendido.
------------------------------------------------------------------------------------------

SELECT

d.id_detalle,

p.nombre,

d.cantidad,

d.subtotal

FROM detalle_ventas d

INNER JOIN productos p

ON d.id_producto = p.id_producto;

------------------------------------------------------------------------------------------
-- EJEMPLO 8
-- Mostrar nombre del cliente y total de la venta.
------------------------------------------------------------------------------------------

SELECT

c.nombre,

v.total

FROM clientes c

INNER JOIN ventas v

ON c.id_cliente = v.id_cliente;

------------------------------------------------------------------------------------------
-- EJEMPLO 9
-- Mostrar empleado y venta realizada.
------------------------------------------------------------------------------------------

SELECT

e.nombre,

v.id_venta,

v.total

FROM empleados e

INNER JOIN ventas v

ON e.id_empleado = v.id_empleado;

------------------------------------------------------------------------------------------
-- EJEMPLO 10
-- Mostrar cliente, empleado y total.
------------------------------------------------------------------------------------------

SELECT

c.nombre AS cliente,

e.nombre AS empleado,

v.total

FROM ventas v

INNER JOIN clientes c
ON v.id_cliente = c.id_cliente

INNER JOIN empleados e
ON v.id_empleado = e.id_empleado;

------------------------------------------------------------------------------------------
-- EJEMPLO 11
-- Mostrar venta, cliente y método de pago.
------------------------------------------------------------------------------------------

SELECT

v.id_venta,

c.nombre,

m.nombre AS metodo

FROM ventas v

INNER JOIN clientes c
ON c.id_cliente = v.id_cliente

INNER JOIN metodos_pago m
ON m.id_metodo = v.id_metodo;

------------------------------------------------------------------------------------------
-- EJEMPLO 12
-- Mostrar venta, cliente, empleado y método.
------------------------------------------------------------------------------------------

SELECT

v.id_venta,

c.nombre AS cliente,

e.nombre AS empleado,

m.nombre AS metodo

FROM ventas v

INNER JOIN clientes c
ON c.id_cliente = v.id_cliente

INNER JOIN empleados e
ON e.id_empleado = v.id_empleado

INNER JOIN metodos_pago m
ON m.id_metodo = v.id_metodo;

------------------------------------------------------------------------------------------
-- EJEMPLO 13
-- Mostrar el detalle completo de cada venta.
------------------------------------------------------------------------------------------

SELECT

v.id_venta,

c.nombre AS cliente,

p.nombre AS producto,

d.cantidad,

d.precio_unitario,

d.subtotal

FROM detalle_ventas d

INNER JOIN ventas v
ON d.id_venta = v.id_venta

INNER JOIN clientes c
ON c.id_cliente = v.id_cliente

INNER JOIN productos p
ON p.id_producto = d.id_producto;

------------------------------------------------------------------------------------------
-- EJEMPLO 14
-- Mostrar producto y categoría.
------------------------------------------------------------------------------------------

SELECT

p.nombre,

c.nombre AS categoria,

p.stock

FROM productos p

INNER JOIN categorias c

ON p.id_categoria = c.id_categoria;

------------------------------------------------------------------------------------------
-- EJEMPLO 15
-- Mostrar producto, proveedor y categoría.
------------------------------------------------------------------------------------------

SELECT

p.nombre,

c.nombre AS categoria,

pr.nombre AS proveedor,

p.precio

FROM productos p

INNER JOIN categorias c
ON c.id_categoria = p.id_categoria

INNER JOIN proveedores pr
ON pr.id_proveedor = p.id_proveedor;

------------------------------------------------------------------------------------------
-- EJEMPLO 16
-- Mostrar todas las promociones aplicadas a los productos.
------------------------------------------------------------------------------------------

SELECT

p.nombre,

pro.nombre,

pro.descuento

FROM productos_promociones pp

INNER JOIN productos p
ON pp.id_producto = p.id_producto

INNER JOIN promociones pro
ON pp.id_promocion = pro.id_promocion;

------------------------------------------------------------------------------------------
-- EJEMPLO 17
-- Mostrar usuarios con su rol.
------------------------------------------------------------------------------------------

SELECT

u.usuario,

r.nombre AS rol

FROM usuarios u

INNER JOIN roles r

ON u.id_rol = r.id_rol;

------------------------------------------------------------------------------------------
-- EJEMPLO 18
-- Mostrar nombre del cliente y producto comprado.
------------------------------------------------------------------------------------------

SELECT

c.nombre,

p.nombre

FROM detalle_ventas d

INNER JOIN ventas v
ON d.id_venta=v.id_venta

INNER JOIN clientes c
ON v.id_cliente=c.id_cliente

INNER JOIN productos p
ON d.id_producto=p.id_producto;

------------------------------------------------------------------------------------------
-- EJEMPLO 19
-- Mostrar cliente, producto y cantidad.
------------------------------------------------------------------------------------------

SELECT

c.nombre,

p.nombre,

d.cantidad

FROM detalle_ventas d

INNER JOIN ventas v
ON d.id_venta=v.id_venta

INNER JOIN clientes c
ON c.id_cliente=v.id_cliente

INNER JOIN productos p
ON p.id_producto=d.id_producto;

------------------------------------------------------------------------------------------
-- EJEMPLO 20
-- Mostrar cliente, empleado, producto y método de pago.
------------------------------------------------------------------------------------------

SELECT

c.nombre AS cliente,

e.nombre AS empleado,

p.nombre AS producto,

m.nombre AS metodo,

d.cantidad,

d.subtotal

FROM detalle_ventas d

INNER JOIN ventas v
ON d.id_venta=v.id_venta

INNER JOIN clientes c
ON c.id_cliente=v.id_cliente

INNER JOIN empleados e
ON e.id_empleado=v.id_empleado

INNER JOIN productos p
ON p.id_producto=d.id_producto

INNER JOIN metodos_pago m
ON m.id_metodo=v.id_metodo;

------------------------------------------------------------------------------------------
-- EJERCICIOS TIPO EXAMEN
------------------------------------------------------------------------------------------

-- 1. Mostrar el cliente y el total de cada venta.

SELECT
c.nombre,
v.total
FROM clientes c
INNER JOIN ventas v
ON c.id_cliente=v.id_cliente;

---------------------------------------------------------

-- 2. Mostrar el empleado que atendió cada venta.

SELECT
e.nombre,
v.id_venta
FROM empleados e
INNER JOIN ventas v
ON e.id_empleado=v.id_empleado;

---------------------------------------------------------

-- 3. Mostrar el nombre del producto vendido y la cantidad.

SELECT
p.nombre,
d.cantidad
FROM detalle_ventas d
INNER JOIN productos p
ON d.id_producto=p.id_producto;

---------------------------------------------------------

-- 4. Mostrar cliente, producto y subtotal.

SELECT
c.nombre,
p.nombre,
d.subtotal

FROM detalle_ventas d

INNER JOIN ventas v
ON d.id_venta=v.id_venta

INNER JOIN clientes c
ON c.id_cliente=v.id_cliente

INNER JOIN productos p
ON p.id_producto=d.id_producto;

---------------------------------------------------------

-- 5. Mostrar cliente, empleado, producto y categoría.

SELECT

c.nombre AS cliente,

e.nombre AS empleado,

p.nombre AS producto,

cat.nombre AS categoria

FROM detalle_ventas d

INNER JOIN ventas v
ON d.id_venta=v.id_venta

INNER JOIN clientes c
ON c.id_cliente=v.id_cliente

INNER JOIN empleados e
ON e.id_empleado=v.id_empleado

INNER JOIN productos p
ON p.id_producto=d.id_producto

INNER JOIN categorias cat
ON cat.id_categoria=p.id_categoria;

/*****************************************************************************************

                RESUMEN

INNER JOIN

Sintaxis:

SELECT columnas

FROM tabla1

INNER JOIN tabla2

ON tabla1.id = tabla2.id;

Recuerda:

FROM = tabla principal.

INNER JOIN = tabla relacionada.

ON = condición que une ambas tablas.

*****************************************************************************************/

/*****************************************************************************************
    PRÁCTICA COMPLETA POSTGRESQL
    PARTE 4.2 - LEFT JOIN, RIGHT JOIN Y FULL OUTER JOIN

    En esta parte aprenderás:

    ✔ LEFT JOIN
    ✔ RIGHT JOIN
    ✔ FULL OUTER JOIN
    ✔ Diferencias entre JOIN
    ✔ Consultas tipo examen

******************************************************************************************/

------------------------------------------------------------------------------------------
-- ¿QUÉ HACE LEFT JOIN?
------------------------------------------------------------------------------------------

-- Muestra TODOS los registros de la tabla de la izquierda,
-- aunque no tengan coincidencia en la tabla derecha.

------------------------------------------------------------------------------------------
-- EJEMPLO 1
-- Mostrar todos los clientes y sus ventas.
------------------------------------------------------------------------------------------

SELECT

c.id_cliente,
c.nombre,
v.id_venta,
v.total

FROM clientes c

LEFT JOIN ventas v

ON c.id_cliente = v.id_cliente;

------------------------------------------------------------------------------------------
-- EJEMPLO 2
-- Clientes que NUNCA han comprado.
------------------------------------------------------------------------------------------

SELECT

c.id_cliente,
c.nombre,
c.apellido

FROM clientes c

LEFT JOIN ventas v

ON c.id_cliente = v.id_cliente

WHERE v.id_venta IS NULL;

------------------------------------------------------------------------------------------
-- EJEMPLO 3
-- Todos los productos y si han sido vendidos.
------------------------------------------------------------------------------------------

SELECT

p.nombre,
d.cantidad

FROM productos p

LEFT JOIN detalle_ventas d

ON p.id_producto = d.id_producto;

------------------------------------------------------------------------------------------
-- EJEMPLO 4
-- Productos nunca vendidos.
------------------------------------------------------------------------------------------

SELECT

p.nombre

FROM productos p

LEFT JOIN detalle_ventas d

ON p.id_producto = d.id_producto

WHERE d.id_producto IS NULL;

------------------------------------------------------------------------------------------
-- EJEMPLO 5
-- Todas las categorías con sus productos.
------------------------------------------------------------------------------------------

SELECT

c.nombre AS categoria,
p.nombre AS producto

FROM categorias c

LEFT JOIN productos p

ON c.id_categoria = p.id_categoria;

------------------------------------------------------------------------------------------
-- ¿QUÉ HACE RIGHT JOIN?
------------------------------------------------------------------------------------------

-- Muestra TODOS los registros de la tabla derecha,
-- aunque no tengan coincidencia en la izquierda.

------------------------------------------------------------------------------------------
-- EJEMPLO 6
-- Todas las ventas con su cliente.
------------------------------------------------------------------------------------------

SELECT

c.nombre,
v.id_venta,
v.total

FROM clientes c

RIGHT JOIN ventas v

ON c.id_cliente = v.id_cliente;

------------------------------------------------------------------------------------------
-- EJEMPLO 7
-- Todos los productos vendidos.
------------------------------------------------------------------------------------------

SELECT

p.nombre,
d.cantidad

FROM productos p

RIGHT JOIN detalle_ventas d

ON p.id_producto = d.id_producto;

------------------------------------------------------------------------------------------
-- EJEMPLO 8
-- Todos los empleados y ventas.
------------------------------------------------------------------------------------------

SELECT

e.nombre,
v.id_venta

FROM empleados e

RIGHT JOIN ventas v

ON e.id_empleado = v.id_empleado;

------------------------------------------------------------------------------------------
-- ¿QUÉ HACE FULL OUTER JOIN?
------------------------------------------------------------------------------------------

-- Devuelve TODOS los registros de ambas tablas,
-- tengan o no coincidencias.

------------------------------------------------------------------------------------------
-- EJEMPLO 9
-- Clientes y ventas.
------------------------------------------------------------------------------------------

SELECT

c.nombre,
v.id_venta

FROM clientes c

FULL OUTER JOIN ventas v

ON c.id_cliente = v.id_cliente;

------------------------------------------------------------------------------------------
-- EJEMPLO 10
-- Productos y detalle de ventas.
------------------------------------------------------------------------------------------

SELECT

p.nombre,
d.cantidad

FROM productos p

FULL OUTER JOIN detalle_ventas d

ON p.id_producto = d.id_producto;

------------------------------------------------------------------------------------------
-- EJEMPLO 11
-- Categorías y productos.
------------------------------------------------------------------------------------------

SELECT

c.nombre,
p.nombre

FROM categorias c

FULL OUTER JOIN productos p

ON c.id_categoria = p.id_categoria;

------------------------------------------------------------------------------------------
-- EJEMPLO 12
-- Proveedores y productos.
------------------------------------------------------------------------------------------

SELECT

pr.nombre,
p.nombre

FROM proveedores pr

FULL OUTER JOIN productos p

ON pr.id_proveedor = p.id_proveedor;

------------------------------------------------------------------------------------------
-- EJEMPLO 13
-- Cliente, venta y método de pago.
------------------------------------------------------------------------------------------

SELECT

c.nombre,
v.id_venta,
m.nombre AS metodo

FROM clientes c

LEFT JOIN ventas v
ON c.id_cliente = v.id_cliente

LEFT JOIN metodos_pago m
ON v.id_metodo = m.id_metodo;

------------------------------------------------------------------------------------------
-- EJEMPLO 14
-- Producto, categoría y proveedor.
------------------------------------------------------------------------------------------

SELECT

p.nombre,
c.nombre AS categoria,
pr.nombre AS proveedor

FROM productos p

LEFT JOIN categorias c
ON p.id_categoria = c.id_categoria

LEFT JOIN proveedores pr
ON p.id_proveedor = pr.id_proveedor;

------------------------------------------------------------------------------------------
-- EJEMPLO 15
-- Venta completa aunque falte algún dato relacionado.
------------------------------------------------------------------------------------------

SELECT

v.id_venta,
c.nombre,
e.nombre,
m.nombre

FROM ventas v

LEFT JOIN clientes c
ON v.id_cliente = c.id_cliente

LEFT JOIN empleados e
ON v.id_empleado = e.id_empleado

LEFT JOIN metodos_pago m
ON v.id_metodo = m.id_metodo;

------------------------------------------------------------------------------------------
-- EJERCICIOS TIPO EXAMEN
------------------------------------------------------------------------------------------

-- 1. Mostrar todos los clientes aunque no hayan comprado.

SELECT
c.nombre,
v.id_venta

FROM clientes c

LEFT JOIN ventas v
ON c.id_cliente = v.id_cliente;

----------------------------------------------------------

-- 2. Mostrar únicamente los clientes sin compras.

SELECT
c.nombre

FROM clientes c

LEFT JOIN ventas v
ON c.id_cliente = v.id_cliente

WHERE v.id_venta IS NULL;

----------------------------------------------------------

-- 3. Mostrar todos los productos aunque no se hayan vendido.

SELECT
p.nombre,
d.cantidad

FROM productos p

LEFT JOIN detalle_ventas d
ON p.id_producto = d.id_producto;

----------------------------------------------------------

-- 4. Mostrar únicamente productos no vendidos.

SELECT
p.nombre

FROM productos p

LEFT JOIN detalle_ventas d
ON p.id_producto = d.id_producto

WHERE d.id_producto IS NULL;

----------------------------------------------------------

-- 5. Mostrar todas las categorías aunque no tengan productos.

SELECT
c.nombre,
p.nombre

FROM categorias c

LEFT JOIN productos p
ON c.id_categoria = p.id_categoria;

----------------------------------------------------------

-- 6. Mostrar todas las ventas aunque no tengan cliente asociado.

SELECT
c.nombre,
v.id_venta

FROM clientes c

RIGHT JOIN ventas v
ON c.id_cliente = v.id_cliente;

----------------------------------------------------------

-- 7. Mostrar todos los registros de clientes y ventas.

SELECT
c.nombre,
v.id_venta

FROM clientes c

FULL OUTER JOIN ventas v
ON c.id_cliente = v.id_cliente;

/*****************************************************************************************

RESUMEN

INNER JOIN
✔ Solo muestra registros relacionados.

LEFT JOIN
✔ Todos los registros de la izquierda.

RIGHT JOIN
✔ Todos los registros de la derecha.

FULL OUTER JOIN
✔ Todos los registros de ambas tablas.

*****************************************************************************************/

/*****************************************************************************************
        PRÁCTICA COMPLETA POSTGRESQL
        PARTE 4.3A - CROSS JOIN Y SELF JOIN

        Temas:

        ✔ CROSS JOIN
        ✔ SELF JOIN
        ✔ Alias
        ✔ Consultas avanzadas

******************************************************************************************/

------------------------------------------------------------------------------------------
-- ¿QUÉ ES UN CROSS JOIN?
------------------------------------------------------------------------------------------

-- Une TODOS los registros de una tabla con TODOS los registros
-- de otra tabla.

-- Si una tabla tiene 5 registros y otra tiene 10,
-- el resultado tendrá 50 registros.

------------------------------------------------------------------------------------------
-- EJEMPLO 1
------------------------------------------------------------------------------------------

SELECT

c.nombre,
m.nombre

FROM clientes c

CROSS JOIN metodos_pago m;

------------------------------------------------------------------------------------------
-- EJEMPLO 2
------------------------------------------------------------------------------------------

SELECT

e.nombre,

cat.nombre

FROM empleados e

CROSS JOIN categorias cat;

------------------------------------------------------------------------------------------
-- EJEMPLO 3
------------------------------------------------------------------------------------------

SELECT

p.nombre,

m.nombre

FROM productos p

CROSS JOIN metodos_pago m;

------------------------------------------------------------------------------------------
-- EJEMPLO 4
------------------------------------------------------------------------------------------

SELECT *

FROM categorias

CROSS JOIN promociones;

------------------------------------------------------------------------------------------
-- EJEMPLO 5
------------------------------------------------------------------------------------------

SELECT

c.nombre,

pr.nombre

FROM clientes c

CROSS JOIN proveedores pr;

------------------------------------------------------------------------------------------
-- EJEMPLO 6
------------------------------------------------------------------------------------------

SELECT

u.usuario,

r.nombre

FROM usuarios u

CROSS JOIN roles r;

------------------------------------------------------------------------------------------
-- ¿QUÉ ES UN SELF JOIN?
------------------------------------------------------------------------------------------

-- Un SELF JOIN ocurre cuando una tabla se une consigo misma.

------------------------------------------------------------------------------------------
-- EJEMPLO 7
------------------------------------------------------------------------------------------

SELECT

c1.nombre,

c2.nombre

FROM clientes c1

INNER JOIN clientes c2

ON c1.id_cliente<>c2.id_cliente;

------------------------------------------------------------------------------------------
-- EJEMPLO 8
------------------------------------------------------------------------------------------

SELECT

p1.nombre,

p2.nombre

FROM productos p1

INNER JOIN productos p2

ON p1.id_producto<>p2.id_producto;

------------------------------------------------------------------------------------------
-- EJEMPLO 9
------------------------------------------------------------------------------------------

SELECT

e1.nombre,

e2.nombre

FROM empleados e1

INNER JOIN empleados e2

ON e1.id_empleado<>e2.id_empleado;

------------------------------------------------------------------------------------------
-- EJEMPLO 10
------------------------------------------------------------------------------------------

SELECT

u1.usuario,

u2.usuario

FROM usuarios u1

INNER JOIN usuarios u2

ON u1.id_usuario<>u2.id_usuario;

------------------------------------------------------------------------------------------
-- CONSULTA AVANZADA 1
------------------------------------------------------------------------------------------

SELECT

c.nombre AS cliente,

e.nombre AS empleado,

p.nombre AS producto,

cat.nombre AS categoria,

pr.nombre AS proveedor,

m.nombre AS metodo_pago,

d.cantidad,

d.subtotal

FROM detalle_ventas d

INNER JOIN ventas v

ON d.id_venta=v.id_venta

INNER JOIN clientes c

ON c.id_cliente=v.id_cliente

INNER JOIN empleados e

ON e.id_empleado=v.id_empleado

INNER JOIN productos p

ON p.id_producto=d.id_producto

INNER JOIN categorias cat

ON cat.id_categoria=p.id_categoria

INNER JOIN proveedores pr

ON pr.id_proveedor=p.id_proveedor

INNER JOIN metodos_pago m

ON m.id_metodo=v.id_metodo;

------------------------------------------------------------------------------------------
-- CONSULTA AVANZADA 2
------------------------------------------------------------------------------------------

SELECT

c.nombre,

COUNT(v.id_venta)

FROM clientes c

LEFT JOIN ventas v

ON c.id_cliente=v.id_cliente

GROUP BY c.nombre;

------------------------------------------------------------------------------------------
-- CONSULTA AVANZADA 3
------------------------------------------------------------------------------------------

SELECT

p.nombre,

SUM(d.cantidad)

FROM productos p

INNER JOIN detalle_ventas d

ON p.id_producto=d.id_producto

GROUP BY p.nombre;

------------------------------------------------------------------------------------------
-- CONSULTA AVANZADA 4
------------------------------------------------------------------------------------------

SELECT

e.nombre,

SUM(v.total)

FROM empleados e

INNER JOIN ventas v

ON e.id_empleado=v.id_empleado

GROUP BY e.nombre;

------------------------------------------------------------------------------------------
-- CONSULTA AVANZADA 5
------------------------------------------------------------------------------------------

SELECT

cat.nombre,

COUNT(p.id_producto)

FROM categorias cat

LEFT JOIN productos p

ON cat.id_categoria=p.id_categoria

GROUP BY cat.nombre;

------------------------------------------------------------------------------------------
-- EJERCICIO 1
-- Mostrar cliente, empleado y método de pago.
------------------------------------------------------------------------------------------

SELECT

c.nombre,

e.nombre,

m.nombre

FROM ventas v

INNER JOIN clientes c

ON c.id_cliente=v.id_cliente

INNER JOIN empleados e

ON e.id_empleado=v.id_empleado

INNER JOIN metodos_pago m

ON m.id_metodo=v.id_metodo;

------------------------------------------------------------------------------------------
-- EJERCICIO 2
-- Mostrar producto, proveedor y categoría.
------------------------------------------------------------------------------------------

SELECT

p.nombre,

cat.nombre,

pr.nombre

FROM productos p

INNER JOIN categorias cat

ON cat.id_categoria=p.id_categoria

INNER JOIN proveedores pr

ON pr.id_proveedor=p.id_proveedor;

------------------------------------------------------------------------------------------
-- EJERCICIO 3
-- Mostrar cliente y productos comprados.
------------------------------------------------------------------------------------------

SELECT

c.nombre,

p.nombre,

d.cantidad

FROM detalle_ventas d

INNER JOIN ventas v

ON d.id_venta=v.id_venta

INNER JOIN clientes c

ON c.id_cliente=v.id_cliente

INNER JOIN productos p

ON p.id_producto=d.id_producto;

------------------------------------------------------------------------------------------
-- EJERCICIO 4
-- Mostrar venta completa.
------------------------------------------------------------------------------------------

SELECT

v.id_venta,

c.nombre,

e.nombre,

m.nombre,

p.nombre,

d.cantidad,

d.subtotal

FROM detalle_ventas d

INNER JOIN ventas v

ON d.id_venta=v.id_venta

INNER JOIN clientes c

ON c.id_cliente=v.id_cliente

INNER JOIN empleados e

ON e.id_empleado=v.id_empleado

INNER JOIN metodos_pago m

ON m.id_metodo=v.id_metodo

INNER JOIN productos p

ON p.id_producto=d.id_producto;

------------------------------------------------------------------------------------------
-- EJERCICIO 5
-- Mostrar promociones de cada producto.
------------------------------------------------------------------------------------------

SELECT

p.nombre,

pro.nombre,

pro.descuento

FROM productos_promociones pp

INNER JOIN productos p

ON p.id_producto=pp.id_producto

INNER JOIN promociones pro

ON pro.id_promocion=pp.id_promocion;

/*****************************************************************************************

FIN PARTE 4.3A

Ya dominas:

✔ INNER JOIN
✔ LEFT JOIN
✔ RIGHT JOIN
✔ FULL OUTER JOIN
✔ CROSS JOIN
✔ SELF JOIN
✔ JOIN entre 2 tablas
✔ JOIN entre 3 tablas
✔ JOIN entre 4 tablas
✔ JOIN entre 5 tablas
✔ JOIN entre 6 tablas
✔ JOIN entre 7 tablas

La siguiente parte será:

PARTE 5

✔ GROUP BY
✔ HAVING
✔ COUNT
✔ SUM
✔ AVG
✔ MIN
✔ MAX
✔ Más de 60 ejercicios tipo examen.

*****************************************************************************************/}

