# PostgreSQL
---
## Crear una tabla

```
CREATE TABLE clientes(
    id_cliente SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    ciudad VARCHAR(100)
);

```
## Crear una clave foránea

```
CREATE TABLE ventas(
    id_venta SERIAL PRIMARY KEY,
    id_cliente INT,
    FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente)
);

```
## Insertar

```
INSERT INTO clientes(nombre, ciudad)
VALUES ('Leonardo', 'Barranquilla');

```
## Consultar

```
SELECT * FROM clientes;
Filtrar
SELECT *
FROM clientes
WHERE ciudad = 'Barranquilla';

```
## Ordenar

```
SELECT *
FROM productos
ORDER BY precio DESC;

```

## Agrupar

```
SELECT ciudad, COUNT(*)
FROM clientes
GROUP BY ciudad;
JOIN
SELECT c.nombre, v.total
FROM clientes c
INNER JOIN ventas v
ON c.id_cliente = v.id_cliente;

```
## Actualizar

```
UPDATE productos
SET precio = precio * 1.10
WHERE id_producto = 1;

```
## Eliminar

```
DELETE FROM clientes
WHERE id_cliente = 5;

```

