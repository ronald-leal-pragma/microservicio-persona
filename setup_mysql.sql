-- =========================================================
-- MYSQL SETUP SCRIPT - Microservicio Persona
-- =========================================================
-- Este script crea la base de datos y el usuario necesarios
-- para el microservicio de personas
-- =========================================================

-- Crear la base de datos si no existe
CREATE DATABASE IF NOT EXISTS persona_db;

-- Crear el usuario si no existe
CREATE USER IF NOT EXISTS 'user_persona'@'localhost' IDENTIFIED BY '18566621';

-- Otorgar permisos al usuario sobre la base de datos
GRANT ALL PRIVILEGES ON persona_db.* TO 'user_persona'@'localhost';

-- Aplicar los cambios
FLUSH PRIVILEGES;

-- Usar la base de datos
USE persona_db;

-- Crear la tabla persona (schema.sql se ejecutará en el arranque)
-- Esta tabla se crea automáticamente desde src/main/resources/schema.sql
-- pero aquí está el DDL para referencia manual si es necesario:

/*
CREATE TABLE IF NOT EXISTS persona (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    documento VARCHAR(20) NOT NULL UNIQUE
);

-- Crear índices para mejorar el rendimiento de búsquedas
CREATE INDEX idx_persona_email ON persona(email);
CREATE INDEX idx_persona_documento ON persona(documento);
*/

-- Verificar la estructura
SELECT '✅ Base de datos persona_db creada' AS Status;
SELECT '✅ Usuario user_persona creado con permisos' AS Status;
SELECT '✅ La tabla persona se creará automáticamente al iniciar el microservicio' AS Status;
SELECT '🔗 Cadena de conexión: r2dbc:mysql://localhost:3306/persona_db' AS Info;
