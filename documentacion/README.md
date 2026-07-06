# Project Name

Database Design Project

---

## Description

This project consists of designing and implementing a PostgreSQL database based on an Excel dataset.

The data was analyzed, normalized, and organized into different related tables following database design principles.

---

## Objective

The objective of this project is to create a normalized relational database, define the relationships between entities, and perform SQL queries.

---

## Technologies

- PostgreSQL
- pgAdmin
- SQL
- Draw.io
- Redmine

---

## Database Design

The database was designed using an Entity-Relationship Diagram (ERD).

The model includes primary keys, foreign keys, and relationships between entities.

---

## Normalization

The database was normalized up to Third Normal Form (3NF).

- First Normal Form (1NF)
- Second Normal Form (2NF)
- Third Normal Form (3NF)

This process removed duplicated data and improved data consistency.

---

## Main Entities

- Customers
- Products
- Categories
- Employees
- Sales
- Sale Details

---

## Relationships

- One customer can have many sales.
- One employee can manage many sales.
- One sale can contain many products.
- One category can contain many products.

---

## SQL Features

The project includes:

- CREATE DATABASE
- CREATE TABLE
- INSERT
- UPDATE
- DELETE
- SELECT
- JOIN
- GROUP BY
- HAVING
- Views
- Indexes

---

## Author

Leonardo Iván Ayala Pérez




```
=========================================
DATABASE README - ENGLISH VOCABULARY
=========================================

PROJECT → Proyecto
PROJECT NAME → Nombre del proyecto
DESCRIPTION → Descripción
INTRODUCTION → Introducción
OBJECTIVE → Objetivo
SCOPE → Alcance
RESULTS → Resultados
CONCLUSION → Conclusión
AUTHOR → Autor
TEAM → Equipo
TECHNOLOGIES → Tecnologías
DOCUMENTATION → Documentación

=========================================
DATABASE
=========================================

DATABASE → Base de datos
RELATIONAL DATABASE → Base de datos relacional
SCHEMA → Esquema
TABLE → Tabla
COLUMN → Columna
ROW → Fila
FIELD → Campo
RECORD → Registro
DATA → Datos
DATASET → Conjunto de datos
EXCEL FILE → Archivo de Excel
SPREADSHEET → Hoja de cálculo

=========================================
ENTITY-RELATIONSHIP
=========================================

ENTITY → Entidad
RELATIONSHIP → Relación
ENTITY RELATIONSHIP DIAGRAM (ERD) → Diagrama Entidad-Relación
CARDINALITY → Cardinalidad
ATTRIBUTE → Atributo
ENTITY TYPE → Tipo de entidad

=========================================
KEYS
=========================================

PRIMARY KEY → Clave primaria
FOREIGN KEY → Clave foránea
COMPOSITE KEY → Clave compuesta
UNIQUE → Único
NOT NULL → No nulo
DEFAULT VALUE → Valor por defecto
CONSTRAINT → Restricción
REFERENCE → Referencia

=========================================
NORMALIZATION
=========================================

NORMALIZATION → Normalización
FIRST NORMAL FORM (1NF) → Primera Forma Normal
SECOND NORMAL FORM (2NF) → Segunda Forma Normal
THIRD NORMAL FORM (3NF) → Tercera Forma Normal
REDUNDANCY → Redundancia
DEPENDENCY → Dependencia
PARTIAL DEPENDENCY → Dependencia parcial
TRANSITIVE DEPENDENCY → Dependencia transitiva
DUPLICATE DATA → Datos duplicados
REPEATED VALUES → Valores repetidos

=========================================
SQL
=========================================

QUERY → Consulta
SELECT → Seleccionar
INSERT → Insertar
UPDATE → Actualizar
DELETE → Eliminar
CREATE → Crear
ALTER → Modificar
DROP → Eliminar
TRUNCATE → Vaciar
VIEW → Vista
INDEX → Índice
JOIN → Unión
INNER JOIN → Unión interna
LEFT JOIN → Unión izquierda
RIGHT JOIN → Unión derecha
FULL OUTER JOIN → Unión externa completa
GROUP BY → Agrupar
HAVING → Filtrar grupos
ORDER BY → Ordenar
WHERE → Filtrar
LIMIT → Limitar
DISTINCT → Distinto

=========================================
FUNCTIONS
=========================================

COUNT → Contar
SUM → Sumar
AVERAGE (AVG) → Promedio
MAXIMUM (MAX) → Máximo
MINIMUM (MIN) → Mínimo
TOTAL → Total
VALUE → Valor
AMOUNT → Cantidad

=========================================
RELATIONSHIPS
=========================================

ONE TO ONE → Uno a Uno
ONE TO MANY → Uno a Muchos
MANY TO MANY → Muchos a Muchos
PARENT TABLE → Tabla Padre
CHILD TABLE → Tabla Hija
BRIDGE TABLE → Tabla Puente
JUNCTION TABLE → Tabla Intermedia

=========================================
COMMON ENTITIES
=========================================

CUSTOMER → Cliente
CLIENT → Cliente
USER → Usuario
EMPLOYEE → Empleado
ADMINISTRATOR → Administrador
SUPPLIER → Proveedor
PRODUCT → Producto
CATEGORY → Categoría
SALE → Venta
SALE DETAIL → Detalle de Venta
ORDER → Pedido
PURCHASE → Compra
INVOICE → Factura
PAYMENT → Pago
PAYMENT METHOD → Método de Pago
COMPANY → Empresa
STORE → Tienda
WAREHOUSE → Almacén
DEPARTMENT → Departamento
STUDENT → Estudiante
TEACHER → Profesor
COURSE → Curso
SUBJECT → Materia
PATIENT → Paciente
DOCTOR → Médico
APPOINTMENT → Cita
ROOM → Habitación
BOOKING → Reserva

=========================================
ACTIONS
=========================================

CREATE → Crear
READ → Leer
UPDATE → Actualizar
DELETE → Eliminar
ADD → Agregar
REMOVE → Eliminar
MODIFY → Modificar
INSERT → Insertar
STORE → Almacenar
SAVE → Guardar
SEARCH → Buscar
FILTER → Filtrar
SORT → Ordenar
CONNECT → Conectar
LINK → Vincular
MANAGE → Gestionar
ORGANIZE → Organizar
ANALYZE → Analizar
DESIGN → Diseñar
IMPLEMENT → Implementar
GENERATE → Generar
DISPLAY → Mostrar
RETRIEVE → Recuperar
EXPORT → Exportar
IMPORT → Importar

=========================================
DATABASE DESIGN
=========================================

DATABASE DESIGN → Diseño de Base de Datos
DATABASE MODEL → Modelo de Base de Datos
DATABASE STRUCTURE → Estructura de la Base de Datos
TABLE STRUCTURE → Estructura de la Tabla
RELATIONAL MODEL → Modelo Relacional
DATA MODEL → Modelo de Datos
BUSINESS RULES → Reglas de Negocio
DATA INTEGRITY → Integridad de los Datos
CONSISTENCY → Consistencia
SCALABILITY → Escalabilidad
PERFORMANCE → Rendimiento
OPTIMIZATION → Optimización

=========================================
VERY IMPORTANT WORDS
=========================================

PROJECT
DATABASE
TABLE
COLUMN
ROW
FIELD
ENTITY
ATTRIBUTE
RELATIONSHIP
PRIMARY KEY
FOREIGN KEY
NORMALIZATION
QUERY
SELECT
INSERT
UPDATE
DELETE
JOIN
GROUP BY
HAVING
ORDER BY
VIEW
INDEX
CUSTOMER
PRODUCT
EMPLOYEE
SALE
CATEGORY
SUPPLIER
DATA
EXCEL
REPORT
README
```
El punto 4 documenta el proceso de normalización aplicado a la tabla plana original. En 1FN se estandarizaron los valores de texto (tildes, mayúsculas, abreviaturas) y se confirmó order_id como llave única, ya que sin esa limpieza previa no era posible agrupar correctamente la información aunque los datos fueran atómicos. En 2FN se separaron los atributos que describen entidades propias del negocio (Cliente, Técnico, Equipo, Sede) en tablas independientes, eliminando la redundancia de repetir esos datos en cada orden de servicio. En 3FN se eliminaron las dependencias transitivas restantes —Equipo→Categoría y Sede→Ciudad— creando EquipmentCategory y City como entidades propias, para que ningún atributo no clave dependa de otro atributo no clave. El resultado es un modelo de 7 entidades sin redundancia, que evita las anomalías de actualización, inserción y eliminación descritas en el punto 3.
English
Section 4 documents the normalization process applied to the original flat table. In 1NF, text values were standardized (accents, casing, abbreviations) and order_id was confirmed as the unique key, since without that cleanup the data couldn't be grouped correctly even though it was already atomic. In 2NF, attributes describing independent business entities (Client, Technician, Equipment, Branch) were split into their own tables, removing the redundancy of repeating that data on every service order. In 3NF, the remaining transitive dependencies — Equipment→Category and Branch→City — were removed by creating EquipmentCategory and City as their own entities, so no non-key attribute depends on another non-key attribute. The result is a 7-entity model with no redundancy, avoiding the update, insertion, and deletion anomalies described in section 3.