# Microservicio Persona

Microservicio para la gestión de personas en la plataforma de Bootcamps.

## Tecnologías

- **Java 17**
- **Spring Boot 3.2.1**
- **Spring WebFlux** (Programación reactiva)
- **R2DBC MySQL** (Base de datos reactiva)
- **Resilience4j** (Circuit Breaker)
- **Lombok**
- **MapStruct**

## Puerto

- **8084**

## Base de Datos

- **Nombre**: `persona_db`
- **Usuario**: `user_persona`
- **Puerto MySQL**: `3306`

## Endpoints

### Crear Persona
```http
POST http://localhost:8084/api/persona
Content-Type: application/json

{
  "nombre": "Juan",
  "apellido": "Pérez",
  "email": "juan.perez@example.com",
  "documento": "123456789"
}
```

### Obtener Persona por ID
```http
GET http://localhost:8084/api/persona/1
```

### Obtener Persona por Email
```http
GET http://localhost:8084/api/persona/email/juan.perez@example.com
```

### Obtener Persona por Documento
```http
GET http://localhost:8084/api/persona/documento/123456789
```

### Listar Todas las Personas
```http
GET http://localhost:8084/api/persona
```

## Configuración de Base de Datos

### Crear Base de Datos y Usuario

```sql
CREATE DATABASE IF NOT EXISTS persona_db;

CREATE USER IF NOT EXISTS 'user_persona'@'localhost' IDENTIFIED BY '18566621';

GRANT ALL PRIVILEGES ON persona_db.* TO 'user_persona'@'localhost';

FLUSH PRIVILEGES;
```

## Ejecutar el Microservicio

```bash
.\gradlew.bat bootRun
```

## Circuit Breaker

El microservicio tiene Circuit Breaker configurado en:
- Todas las operaciones de persistencia (savePersona, findById, findByEmail, findByDocumento, findAll)
- Timeout: 3 segundos
- Umbral de fallos: 50%
- Ventana deslizante: 10 llamadas

### Monitorear Circuit Breaker

```http
GET http://localhost:8084/actuator/health
GET http://localhost:8084/actuator/circuitbreakers
```

## Swagger/OpenAPI

```http
GET http://localhost:8084/swagger-ui.html
```
