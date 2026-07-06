/*****************************************************************************************
        PRÁCTICA COMPLETA POSTGRESQL
        PARTE 3.3A - EJERCICIOS TIPO EXAMEN (1 - 25)

        Objetivo:
        Resolver consultas como las que normalmente ponen en un parcial.

******************************************************************************************/

------------------------------------------------------------------------------------------
-- EJERCICIO 1
-- Mostrar todos los clientes.
------------------------------------------------------------------------------------------

SELECT *
FROM clientes;

------------------------------------------------------------------------------------------
-- EJERCICIO 2
-- Mostrar únicamente el nombre y apellido de todos los clientes.
------------------------------------------------------------------------------------------

SELECT nombre, apellido
FROM clientes;

------------------------------------------------------------------------------------------
-- EJERCICIO 3
-- Mostrar todos los productos ordenados de mayor a menor precio.
------------------------------------------------------------------------------------------

SELECT *
FROM productos
ORDER BY precio DESC;

------------------------------------------------------------------------------------------
-- EJERCICIO 4
-- Mostrar los cinco productos más caros.
------------------------------------------------------------------------------------------

SELECT *
FROM productos
ORDER BY precio DESC
LIMIT 5;

------------------------------------------------------------------------------------------
-- EJERCICIO 5
-- Mostrar los cinco productos más baratos.
------------------------------------------------------------------------------------------

SELECT *
FROM productos
ORDER BY precio ASC
LIMIT 5;

------------------------------------------------------------------------------------------
-- EJERCICIO 6
-- Mostrar todos los clientes que viven en Barranquilla.
------------------------------------------------------------------------------------------

SELECT *
FROM clientes
WHERE ciudad='Barranquilla';

------------------------------------------------------------------------------------------
-- EJERCICIO 7
-- Mostrar todos los clientes que NO viven en Barranquilla.
------------------------------------------------------------------------------------------

SELECT *
FROM clientes
WHERE ciudad<>'Barranquilla';

------------------------------------------------------------------------------------------
-- EJERCICIO 8
-- Mostrar productos cuyo precio sea mayor a 1.000.000.
------------------------------------------------------------------------------------------

SELECT *
FROM productos
WHERE precio>1000000;

------------------------------------------------------------------------------------------
-- EJERCICIO 9
-- Mostrar productos cuyo precio esté entre 500.000 y 3.000.000.
------------------------------------------------------------------------------------------

SELECT *
FROM productos
WHERE precio BETWEEN 500000 AND 3000000;

------------------------------------------------------------------------------------------
-- EJERCICIO 10
-- Mostrar productos cuyo stock sea menor que 10.
------------------------------------------------------------------------------------------

SELECT *
FROM productos
WHERE stock<10;

------------------------------------------------------------------------------------------
-- EJERCICIO 11
-- Mostrar empleados con salario superior a 2.500.000.
------------------------------------------------------------------------------------------

SELECT *
FROM empleados
WHERE salario>2500000;

------------------------------------------------------------------------------------------
-- EJERCICIO 12
-- Mostrar clientes cuyo nombre empiece por la letra A.
------------------------------------------------------------------------------------------

SELECT *
FROM clientes
WHERE nombre LIKE 'A%';

------------------------------------------------------------------------------------------
-- EJERCICIO 13
-- Mostrar clientes cuyo apellido termine en EZ.
------------------------------------------------------------------------------------------

SELECT *
FROM clientes
WHERE apellido ILIKE '%ez';

------------------------------------------------------------------------------------------
-- EJERCICIO 14
-- Mostrar productos cuyo nombre contenga la palabra "Samsung".
------------------------------------------------------------------------------------------

SELECT *
FROM productos
WHERE nombre ILIKE '%Samsung%';

------------------------------------------------------------------------------------------
-- EJERCICIO 15
-- Mostrar productos de las categorías 1 y 2.
------------------------------------------------------------------------------------------

SELECT *
FROM productos
WHERE id_categoria IN(1,2);

------------------------------------------------------------------------------------------
-- EJERCICIO 16
-- Mostrar productos que NO pertenecen a la categoría 3.
------------------------------------------------------------------------------------------

SELECT *
FROM productos
WHERE id_categoria<>3;

------------------------------------------------------------------------------------------
-- EJERCICIO 17
-- Mostrar los clientes ordenados por apellido.
------------------------------------------------------------------------------------------

SELECT *
FROM clientes
ORDER BY apellido;

------------------------------------------------------------------------------------------
-- EJERCICIO 18
-- Mostrar los clientes ordenados por ciudad y nombre.
------------------------------------------------------------------------------------------

SELECT *
FROM clientes
ORDER BY ciudad,nombre;

------------------------------------------------------------------------------------------
-- EJERCICIO 19
-- Mostrar el precio con IVA (19%).
------------------------------------------------------------------------------------------

SELECT
nombre,
precio,
ROUND(precio*1.19,2) AS precio_con_iva
FROM productos;

------------------------------------------------------------------------------------------
-- EJERCICIO 20
-- Mostrar el precio con descuento del 15%.
------------------------------------------------------------------------------------------

SELECT
nombre,
precio,
ROUND(precio*0.85,2) AS precio_descuento
FROM productos;

------------------------------------------------------------------------------------------
-- EJERCICIO 21
-- Mostrar nombre completo de cada cliente.
------------------------------------------------------------------------------------------

SELECT
CONCAT(nombre,' ',apellido) AS nombre_completo
FROM clientes;

------------------------------------------------------------------------------------------
-- EJERCICIO 22
-- Mostrar el nombre completo en mayúsculas.
------------------------------------------------------------------------------------------

SELECT
UPPER(CONCAT(nombre,' ',apellido)) AS nombre_completo
FROM clientes;

------------------------------------------------------------------------------------------
-- EJERCICIO 23
-- Mostrar cuántas letras tiene cada nombre.
------------------------------------------------------------------------------------------

SELECT
nombre,
LENGTH(nombre) AS cantidad_letras
FROM clientes;

------------------------------------------------------------------------------------------
-- EJERCICIO 24
-- Clasificar productos según su precio.
------------------------------------------------------------------------------------------

SELECT

nombre,

precio,

CASE

WHEN precio<500000 THEN 'Económico'

WHEN precio BETWEEN 500000 AND 3000000
THEN 'Gama Media'

ELSE 'Premium'

END AS categoria

FROM productos;

------------------------------------------------------------------------------------------
-- EJERCICIO 25
-- Clasificar el stock.
------------------------------------------------------------------------------------------

SELECT

nombre,

stock,

CASE

WHEN stock=0 THEN 'Agotado'

WHEN stock<=5 THEN 'Poco'

WHEN stock<=15 THEN 'Normal'

ELSE 'Alto'

END AS estado_stock

FROM productos;

/*****************************************************************************************

PREGUNTAS QUE PUEDEN HACERTE EN EL EXAMEN

1. ¿Qué hace SELECT *?
   → Muestra todas las columnas de una tabla.

2. ¿Qué hace WHERE?
   → Filtra registros.

3. ¿Qué hace ORDER BY?
   → Ordena los resultados.

4. ¿Qué hace LIMIT?
   → Limita la cantidad de filas.

5. ¿Qué hace BETWEEN?
   → Busca valores dentro de un rango.

6. ¿Qué hace LIKE?
   → Busca patrones de texto.

7. ¿Qué hace ILIKE?
   → Igual que LIKE, pero sin distinguir mayúsculas y minúsculas.

8. ¿Qué hace IN?
   → Compara contra una lista de valores.

9. ¿Qué hace CASE?
   → Funciona como un IF dentro de SQL.

10. ¿Qué hace CONCAT?
    → Une cadenas de texto.

******************************************************************************************
FIN PARTE 3.3A
En la PARTE 3.3B continuaremos con otros 25 ejercicios más difíciles antes de
pasar a los JOIN.
******************************************************************************************/


/*****************************************************************************************
        PRÁCTICA COMPLETA POSTGRESQL
        PARTE 3.3B - EJERCICIOS TIPO EXAMEN (26 - 50)

        Temas:
        ✔ Funciones
        ✔ CASE
        ✔ Fechas
        ✔ COALESCE
        ✔ CAST
        ✔ DISTINCT
        ✔ Consultas combinadas
******************************************************************************************/

------------------------------------------------------------------------------------------
-- EJERCICIO 26
-- Mostrar la fecha actual.
------------------------------------------------------------------------------------------

SELECT CURRENT_DATE;

------------------------------------------------------------------------------------------
-- EJERCICIO 27
-- Mostrar la hora actual.
------------------------------------------------------------------------------------------

SELECT CURRENT_TIME;

------------------------------------------------------------------------------------------
-- EJERCICIO 28
-- Mostrar fecha y hora actuales.
------------------------------------------------------------------------------------------

SELECT CURRENT_TIMESTAMP;

------------------------------------------------------------------------------------------
-- EJERCICIO 29
-- Mostrar el año actual.
------------------------------------------------------------------------------------------

SELECT EXTRACT(YEAR FROM CURRENT_DATE) AS año;

------------------------------------------------------------------------------------------
-- EJERCICIO 30
-- Mostrar el mes actual.
------------------------------------------------------------------------------------------

SELECT EXTRACT(MONTH FROM CURRENT_DATE) AS mes;

------------------------------------------------------------------------------------------
-- EJERCICIO 31
-- Mostrar el día actual.
------------------------------------------------------------------------------------------

SELECT EXTRACT(DAY FROM CURRENT_DATE) AS dia;

------------------------------------------------------------------------------------------
-- EJERCICIO 32
-- Mostrar la fecha con formato DD/MM/YYYY.
------------------------------------------------------------------------------------------

SELECT TO_CHAR(CURRENT_DATE,'DD/MM/YYYY');

------------------------------------------------------------------------------------------
-- EJERCICIO 33
-- Mostrar el nombre completo en minúsculas.
------------------------------------------------------------------------------------------

SELECT
LOWER(CONCAT(nombre,' ',apellido))
FROM clientes;

------------------------------------------------------------------------------------------
-- EJERCICIO 34
-- Mostrar el nombre completo con iniciales en mayúscula.
------------------------------------------------------------------------------------------

SELECT
INITCAP(CONCAT(nombre,' ',apellido))
FROM clientes;

------------------------------------------------------------------------------------------
-- EJERCICIO 35
-- Mostrar los productos cuyo precio sea múltiplo de 1000.
------------------------------------------------------------------------------------------

SELECT *
FROM productos
WHERE MOD(precio,1000)=0;

------------------------------------------------------------------------------------------
-- EJERCICIO 36
-- Mostrar el precio elevado al cuadrado.
------------------------------------------------------------------------------------------

SELECT
nombre,
POWER(precio,2)
FROM productos;

------------------------------------------------------------------------------------------
-- EJERCICIO 37
-- Mostrar la raíz cuadrada del precio.
------------------------------------------------------------------------------------------

SELECT
nombre,
SQRT(precio)
FROM productos;

------------------------------------------------------------------------------------------
-- EJERCICIO 38
-- Mostrar el precio redondeado.
------------------------------------------------------------------------------------------

SELECT
nombre,
ROUND(precio)
FROM productos;

------------------------------------------------------------------------------------------
-- EJERCICIO 39
-- Mostrar el precio truncado.
------------------------------------------------------------------------------------------

SELECT
nombre,
TRUNC(precio)
FROM productos;

------------------------------------------------------------------------------------------
-- EJERCICIO 40
-- Mostrar todos los correos en mayúsculas.
------------------------------------------------------------------------------------------

SELECT
UPPER(correo)
FROM clientes;

------------------------------------------------------------------------------------------
-- EJERCICIO 41
-- Mostrar ciudades sin repetir.
------------------------------------------------------------------------------------------

SELECT DISTINCT ciudad
FROM clientes;

------------------------------------------------------------------------------------------
-- EJERCICIO 42
-- Mostrar clientes cuyo teléfono sea NULL.
------------------------------------------------------------------------------------------

SELECT *
FROM clientes
WHERE telefono IS NULL;

------------------------------------------------------------------------------------------
-- EJERCICIO 43
-- Mostrar clientes con teléfono registrado.
------------------------------------------------------------------------------------------

SELECT *
FROM clientes
WHERE telefono IS NOT NULL;

------------------------------------------------------------------------------------------
-- EJERCICIO 44
-- Reemplazar teléfonos NULL por "NO REGISTRADO".
------------------------------------------------------------------------------------------

SELECT
nombre,
COALESCE(telefono,'NO REGISTRADO') AS telefono
FROM clientes;

------------------------------------------------------------------------------------------
-- EJERCICIO 45
-- Convertir el precio a entero.
------------------------------------------------------------------------------------------

SELECT
nombre,
CAST(precio AS INTEGER)
FROM productos;

------------------------------------------------------------------------------------------
-- EJERCICIO 46
-- Mostrar productos con precio mayor a 500000 y stock mayor a 5.
------------------------------------------------------------------------------------------

SELECT *
FROM productos
WHERE precio>500000
AND stock>5;

------------------------------------------------------------------------------------------
-- EJERCICIO 47
-- Mostrar productos con precio mayor a 5 millones o stock menor a 5.
------------------------------------------------------------------------------------------

SELECT *
FROM productos
WHERE precio>5000000
OR stock<5;

------------------------------------------------------------------------------------------
-- EJERCICIO 48
-- Mostrar productos ordenados por categoría y luego por precio.
------------------------------------------------------------------------------------------

SELECT *
FROM productos
ORDER BY id_categoria,precio DESC;

------------------------------------------------------------------------------------------
-- EJERCICIO 49
-- Mostrar el nombre del producto y un mensaje según el stock.
------------------------------------------------------------------------------------------

SELECT

nombre,

CASE

WHEN stock=0 THEN 'SIN EXISTENCIA'

WHEN stock<=5 THEN 'REABASTECER'

WHEN stock<=15 THEN 'STOCK NORMAL'

ELSE 'STOCK SUFICIENTE'

END AS estado

FROM productos;

------------------------------------------------------------------------------------------
-- EJERCICIO 50
-- Consulta completa tipo examen.
------------------------------------------------------------------------------------------

SELECT

UPPER(nombre) AS producto,

precio,

ROUND(precio*1.19,2) AS precio_con_iva,

stock,

CASE

WHEN stock<5 THEN 'COMPRAR'

ELSE 'DISPONIBLE'

END AS estado

FROM productos

WHERE precio>300000

ORDER BY precio DESC

LIMIT 10;

/*****************************************************************************************
                    EJERCICIOS PROPUESTOS (SIN SOLUCIÓN)

1. Mostrar los 3 empleados con mayor salario.

2. Mostrar los clientes cuyo nombre empiece por "C".

3. Mostrar los productos cuyo precio esté entre
   1.000.000 y 5.000.000.

4. Mostrar los productos ordenados por stock.

5. Mostrar únicamente los nombres de las categorías.

6. Mostrar todos los proveedores ordenados alfabéticamente.

7. Mostrar los productos cuyo nombre termine en "g".

8. Mostrar el nombre completo de todos los empleados.

9. Mostrar los salarios con un aumento del 10%.

10. Mostrar todos los clientes ordenados por fecha de registro.

*****************************************************************************************

                FIN PARTE 3

Ya sabes utilizar:

✔ SELECT
✔ DISTINCT
✔ WHERE
✔ AND
✔ OR
✔ NOT
✔ LIKE
✔ ILIKE
✔ BETWEEN
✔ IN
✔ NOT IN
✔ ORDER BY
✔ LIMIT
✔ UPPER
✔ LOWER
✔ INITCAP
✔ LENGTH
✔ CONCAT
✔ ROUND
✔ TRUNC
✔ POWER
✔ SQRT
✔ MOD
✔ CURRENT_DATE
✔ CURRENT_TIME
✔ CURRENT_TIMESTAMP
✔ TO_CHAR
✔ EXTRACT
✔ CASE
✔ COALESCE
✔ CAST

La siguiente parte será la más importante para el examen:

✔ INNER JOIN
✔ LEFT JOIN
✔ RIGHT JOIN
✔ FULL OUTER JOIN
✔ CROSS JOIN
✔ SELF JOIN
✔ JOIN entre 2, 3, 4 y hasta 5 tablas
✔ Más de 60 consultas de práctica con JOIN.

*****************************************************************************************/4