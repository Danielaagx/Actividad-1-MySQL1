DROP DATABASE IF EXISTS biblioteca_campus;

-- PARTE 1. DDL

-- 1.1 Cracion de la bse de datos 
CREATE DATABASE biblioteca_campus;
USE biblioteca_campus;

-- 1.2 Creación de la tabla autor 
CREATE TABLE autor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    nacionalidad VARCHAR(80) NOT NULL
);
-- Creación de la tabla libro 
CREATE TABLE libro (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    genero VARCHAR(80) NOT NULL,
    anio INT NOT NULL,
    id_autor INT NOT NULL,
    CONSTRAINT fk_libro_autor
        FOREIGN KEY (id_autor) REFERENCES autor(id)
);

-- 1.3 Crea la tabla socio sin llave primaria 
CREATE TABLE socio (
    id INT NOT NULL,
    nombre VARCHAR(120) NOT NULL,
    programa VARCHAR(120) NOT NULL,
    telefono VARCHAR(10) NOT NULL
);
-- Agregamos la llave primaria 
ALTER TABLE socio
    ADD PRIMARY KEY (id);

-- 1.4 Ampliamos el varchar de telefono a 'Varchar(15)'
ALTER TABLE socio
    MODIFY telefono VARCHAR(15) NOT NULL;

-- 1.5 Agrega}mos la columna 'ejemplares' a la tabla 'libro'
ALTER TABLE libro
    ADD COLUMN ejemplares INT NOT NULL DEFAULT 1;

-- 1.6 Creamos la tabla prestamo con id AUTO_INCREMENT, fecha_devolucion NULL y 2 FK
CREATE TABLE prestamo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_libro INT NOT NULL,
    id_socio INT NOT NULL,
    fecha_prestamo DATE NOT NULL,
    fecha_devolucion DATE NULL,
    CONSTRAINT fk_prestamo_libro
        FOREIGN KEY (id_libro) REFERENCES libro(id),
    CONSTRAINT fk_prestamo_socio
        FOREIGN KEY (id_socio) REFERENCES socio(id)
);

-- PARTE 2. DML

-- 2.1 Inserta 5 autores, 9 libros, 6 socios y 12 préstamos en orden correcto

INSERT INTO autor (id, nombre, nacionalidad) VALUES
    (1, 'Gabriel García Márquez', 'Colombiana'),
    (2, 'Julio Cortázar', 'Argentina'),
    (3, 'Isabel Allende', 'Chilena'),
    (4, 'Andrew S. Tanenbaum', 'Estadounidense'),
    (5, 'Mario Vargas Llosa', 'Peruana');

INSERT INTO libro (id, titulo, genero, anio, id_autor, ejemplares) VALUES
    (101, 'Cien años de soledad', 'Novela', 1967, 1, 2),
    (102, 'Rayuela', 'Novela', 1963, 2, 1),
    (103, 'La casa de los espíritus', 'Novela', 1982, 3, 3),
    (104, 'El amor en los tiempos del cólera', 'Novela', 1985, 1, 1),
    (105, 'La ciudad y los perros', 'Novela', 1962, 5, 2),
    (106, 'Bestiario', 'Cuento', 1951, 2, 1),
    (107, 'Paula', 'Memorias', 1994, 3, 1),
    (108, 'Redes de computadoras', 'Tecnología', 2011, 4, 4),
    (109, 'Sistemas operativos modernos', 'Tecnología', 2014, 4, 2);

INSERT INTO socio (id, nombre, programa, telefono) VALUES
    (1, 'Laura Gómez', 'Ingeniería de Sistemas', '3001112233'),
    (2, 'Carlos Pérez', 'Tecnología en Sistemas', '3012223344'),
    (3, 'María Rodríguez', 'Ingeniería Industrial', '3023334455'),
    (4, 'Jorge Martínez', 'Ingeniería de Sistemas', '3154445566'),
    (5, 'Sofía Castro', 'Administración', '3165556677'),
    (6, 'Andrés Díaz', 'Ingeniería Electrónica', '3176667788');

INSERT INTO prestamo (id, id_libro, id_socio, fecha_prestamo, fecha_devolucion) VALUES
    (1,  101, 1, '2026-10-01', '2026-10-10'),
    (2,  102, 1, '2026-10-05', '2026-10-15'),
    (3,  103, 2, '2026-10-12', NULL),
    (4,  104, 3, '2026-10-18', '2026-10-28'),
    (5,  102, 2, '2026-11-01', NULL),
    (6,  105, 4, '2026-11-02', '2026-11-09'),
    (7,  106, 5, '2026-11-03', '2026-11-10'),
    (8,  108, 1, '2026-11-04', NULL),
    (9,  109, 3, '2026-11-05', NULL),
    (10, 107, 4, '2026-11-06', '2026-11-12'),
    (11, 101, 6, '2026-11-07', NULL),
    (12, 103, 6, '2026-11-08', '2026-11-14');

-- 2.2 Actualización del préstamo 5
UPDATE prestamo
SET fecha_devolucion = '2026-11-16'
WHERE id = 5;

-- 2.3 Actualización del telefono de 'Jorge'
UPDATE socio
SET telefono = '+573186665544'
WHERE id = 4;

-- 2.4 Un ejemplar más de cada libro 
SET SQL_SAFE_UPDATES = 0;

UPDATE libro
SET ejemplares = ejemplares + 1
WHERE genero = 'Tecnología';

SET SQL_SAFE_UPDATES = 1;

-- 2.5 Eliminamos a andres, teniendo en cuenta que primero eliminamos préstamos, luego el socio
DELETE FROM prestamo
WHERE id_socio = 6;

DELETE FROM socio
WHERE id = 6;

-- PARTE 3. DQL

-- Q1: Libros publicados antes de 1980, del más antiguo al más reciente
SELECT id, titulo, genero, anio, id_autor, ejemplares
FROM libro
WHERE anio < 1980
ORDER BY anio ASC;

-- Q2: Novelas publicadas en 1980 o después
SELECT id, titulo, genero, anio, id_autor, ejemplares
FROM libro
WHERE genero = 'Novela'
  AND anio >= 1980;

-- Q3: Libros que NO son novelas O tienen 3 ejemplares o más
SELECT id, titulo, genero, anio, id_autor, ejemplares
FROM libro
WHERE NOT genero = 'Novela'
   OR ejemplares >= 3;

-- Q4: Préstamos pendientes por devolver
SELECT id, id_libro, id_socio, fecha_prestamo, fecha_devolucion
FROM prestamo
WHERE fecha_devolucion IS NULL;

-- VERIFICACIÓN DE ESTRUCTURA Y RESULTADOS (C3)

SHOW TABLES;
DESCRIBE autor;
DESCRIBE libro;
DESCRIBE socio;
DESCRIBE prestamo;

SELECT * FROM autor;
SELECT * FROM libro;
SELECT * FROM socio;
SELECT * FROM prestamo;

SELECT * FROM prestamo WHERE id_socio = 6;
SELECT * FROM socio WHERE id = 6;