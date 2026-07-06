/*****************************************************************************************
    PRÁCTICA COMPLETA DE POSTGRESQL
    PARTE 1 - CREACIÓN DE LA BASE DE DATOS Y TABLAS

    En esta parte aprenderás:
    ✔ Crear una base de datos
    ✔ Crear tablas
    ✔ Tipos de datos
    ✔ PRIMARY KEY
    ✔ FOREIGN KEY
    ✔ NOT NULL
    ✔ UNIQUE
    ✔ CHECK
    ✔ DEFAULT
    ✔ ON DELETE CASCADE
    ✔ ON UPDATE CASCADE

******************************************************************************************/

----------------------------------------------------
-- CREAR BASE DE DATOS
----------------------------------------------------

CREATE DATABASE tienda;

-- Conectarse a la base de datos (pgAdmin normalmente lo hace manualmente)
-- En psql sería:

-- \c tienda


/*****************************************************************************************
                            TABLA CLIENTES
******************************************************************************************/

CREATE TABLE clientes(

    id_cliente SERIAL PRIMARY KEY,

    nombre VARCHAR(50) NOT NULL,

    apellido VARCHAR(50) NOT NULL,

    correo VARCHAR(100) UNIQUE NOT NULL,

    telefono VARCHAR(20),

    ciudad VARCHAR(50),

    fecha_registro DATE DEFAULT CURRENT_DATE

);



/*****************************************************************************************
                            TABLA EMPLEADOS
******************************************************************************************/

CREATE TABLE empleados(

    id_empleado SERIAL PRIMARY KEY,

    nombre VARCHAR(50) NOT NULL,

    apellido VARCHAR(50),

    cargo VARCHAR(50),

    salario NUMERIC(10,2) CHECK(salario>=0),

    fecha_ingreso DATE DEFAULT CURRENT_DATE

);



/*****************************************************************************************
                            TABLA CATEGORIAS
******************************************************************************************/

CREATE TABLE categorias(

    id_categoria SERIAL PRIMARY KEY,

    nombre VARCHAR(50) UNIQUE NOT NULL,

    descripcion TEXT

);



/*****************************************************************************************
                            TABLA PROVEEDORES
******************************************************************************************/

CREATE TABLE proveedores(

    id_proveedor SERIAL PRIMARY KEY,

    nombre VARCHAR(100) NOT NULL,

    telefono VARCHAR(20),

    correo VARCHAR(100) UNIQUE,

    ciudad VARCHAR(50)

);



/*****************************************************************************************
                            TABLA PRODUCTOS
******************************************************************************************/

CREATE TABLE productos(

    id_producto SERIAL PRIMARY KEY,

    nombre VARCHAR(100) NOT NULL,

    descripcion TEXT,

    precio NUMERIC(10,2) NOT NULL CHECK(precio>0),

    stock INTEGER DEFAULT 0 CHECK(stock>=0),

    fecha_creacion DATE DEFAULT CURRENT_DATE,

    id_categoria INTEGER NOT NULL,

    id_proveedor INTEGER NOT NULL,

    CONSTRAINT fk_categoria
    FOREIGN KEY(id_categoria)
    REFERENCES categorias(id_categoria)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

    CONSTRAINT fk_proveedor
    FOREIGN KEY(id_proveedor)
    REFERENCES proveedores(id_proveedor)
    ON DELETE CASCADE
    ON UPDATE CASCADE

);



/*****************************************************************************************
                            TABLA MÉTODOS DE PAGO
******************************************************************************************/

CREATE TABLE metodos_pago(

    id_metodo SERIAL PRIMARY KEY,

    nombre VARCHAR(50) UNIQUE NOT NULL

);



/*****************************************************************************************
                            TABLA VENTAS
******************************************************************************************/

CREATE TABLE ventas(

    id_venta SERIAL PRIMARY KEY,

    fecha DATE DEFAULT CURRENT_DATE,

    total NUMERIC(12,2) DEFAULT 0 CHECK(total>=0),

    id_cliente INTEGER NOT NULL,

    id_empleado INTEGER NOT NULL,

    id_metodo INTEGER NOT NULL,

    CONSTRAINT fk_cliente
    FOREIGN KEY(id_cliente)
    REFERENCES clientes(id_cliente)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

    CONSTRAINT fk_empleado
    FOREIGN KEY(id_empleado)
    REFERENCES empleados(id_empleado)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

    CONSTRAINT fk_metodo
    FOREIGN KEY(id_metodo)
    REFERENCES metodos_pago(id_metodo)
    ON DELETE CASCADE
    ON UPDATE CASCADE

);



/*****************************************************************************************
                        TABLA DETALLE DE VENTAS
        (Relaciona muchos productos con una venta)
******************************************************************************************/

CREATE TABLE detalle_ventas(

    id_detalle SERIAL PRIMARY KEY,

    cantidad INTEGER NOT NULL CHECK(cantidad>0),

    precio_unitario NUMERIC(10,2) NOT NULL CHECK(precio_unitario>0),

    subtotal NUMERIC(12,2) NOT NULL CHECK(subtotal>=0),

    id_venta INTEGER NOT NULL,

    id_producto INTEGER NOT NULL,

    CONSTRAINT fk_venta
    FOREIGN KEY(id_venta)
    REFERENCES ventas(id_venta)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

    CONSTRAINT fk_producto
    FOREIGN KEY(id_producto)
    REFERENCES productos(id_producto)
    ON DELETE CASCADE
    ON UPDATE CASCADE

);



/*****************************************************************************************
                    TABLA ROLES
******************************************************************************************/

CREATE TABLE roles(

    id_rol SERIAL PRIMARY KEY,

    nombre VARCHAR(50) UNIQUE NOT NULL

);



/*****************************************************************************************
        TABLA USUARIOS
******************************************************************************************/

CREATE TABLE usuarios(

    id_usuario SERIAL PRIMARY KEY,

    usuario VARCHAR(50) UNIQUE NOT NULL,

    contraseña VARCHAR(200) NOT NULL,

    activo BOOLEAN DEFAULT TRUE,

    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    id_rol INTEGER NOT NULL,

    CONSTRAINT fk_rol

    FOREIGN KEY(id_rol)

    REFERENCES roles(id_rol)

    ON DELETE CASCADE

    ON UPDATE CASCADE

);



/*****************************************************************************************
            TABLA MUCHOS A MUCHOS (PRODUCTOS - PROMOCIONES)
******************************************************************************************/

CREATE TABLE promociones(

    id_promocion SERIAL PRIMARY KEY,

    nombre VARCHAR(100),

    descuento NUMERIC(5,2)

    CHECK(descuento>0 AND descuento<=100)

);



CREATE TABLE productos_promociones(

    id_producto INTEGER,

    id_promocion INTEGER,

    PRIMARY KEY(id_producto,id_promocion),

    FOREIGN KEY(id_producto)

    REFERENCES productos(id_producto)

    ON DELETE CASCADE

    ON UPDATE CASCADE,

    FOREIGN KEY(id_promocion)

    REFERENCES promociones(id_promocion)

    ON DELETE CASCADE

    ON UPDATE CASCADE

);



/*****************************************************************************************
                CONSULTAS PARA VERIFICAR QUE TODO SE CREÓ
******************************************************************************************/

-- Mostrar todas las tablas

SELECT *

FROM information_schema.tables

WHERE table_schema='public';



-- Ver estructura de la tabla clientes

SELECT *

FROM information_schema.columns

WHERE table_name='clientes';



-- Ver estructura de productos

SELECT *

FROM information_schema.columns

WHERE table_name='productos';



-- Ver restricciones (PK, FK, UNIQUE, CHECK...)

SELECT *

FROM information_schema.table_constraints;



-- Ver llaves foráneas

SELECT

tc.constraint_name,

tc.table_name,

kcu.column_name,

ccu.table_name AS tabla_referencia,

ccu.column_name AS columna_referencia

FROM information_schema.table_constraints tc

JOIN information_schema.key_column_usage kcu

ON tc.constraint_name=kcu.constraint_name

JOIN information_schema.constraint_column_usage ccu

ON ccu.constraint_name=tc.constraint_name

WHERE tc.constraint_type='FOREIGN KEY';



/*****************************************************************************************
                        FIN DE LA PARTE 1
******************************************************************************************/

/*

Hasta aquí ya sabes crear:

✓ Base de datos
✓ 10 tablas
✓ SERIAL
✓ VARCHAR
✓ TEXT
✓ DATE
✓ TIMESTAMP
✓ NUMERIC
✓ BOOLEAN
✓ PRIMARY KEY
✓ FOREIGN KEY
✓ UNIQUE
✓ CHECK
✓ DEFAULT
✓ ON DELETE CASCADE
✓ ON UPDATE CASCADE
✓ Relación 1 a Muchos
✓ Relación Muchos a Muchos

En la PARTE 2 insertaremos más de 100 registros para poder practicar
consultas reales (SELECT, JOIN, GROUP BY, etc.).
