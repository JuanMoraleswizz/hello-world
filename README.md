# Hola Mundo - Aplicación Go

Una aplicación simple en Go que responde "Hola Mundo" a través de un endpoint HTTP.

## Requisitos

- Docker
- Docker Compose (opcional)

## Uso

### Opción 1: Construir y ejecutar con Docker directamente

```bash
# Construir la imagen
docker build -t helloworld:latest .

# Ejecutar el contenedor
docker run -p 80:80 helloworld:latest

# O en segundo plano
docker run -d -p 80:80 --name helloworld helloworld:latest
```

### Opción 2: Usar Docker Compose (recomendado)

```bash
# Construir y ejecutar
docker-compose up

# O en segundo plano
docker-compose up -d
```

## Probar la aplicación

Una vez que el contenedor esté ejecutándose, puedes acceder al endpoint:

```bash
curl http://localhost
```

Respuesta esperada:
```
Hola Mundo
```

## Detener el contenedor

### Con Docker:
```bash
docker stop helloworld
docker rm helloworld
```

### Con Docker Compose:
```bash
docker-compose down
```

## Estructura del proyecto

```
helloworld/
├── Dockerfile           # Archivo para construir la imagen Docker
├── docker-compose.yml   # Configuración de Docker Compose
├── .dockerignore        # Archivos a excluir en la construcción
├── main.go             # Punto de entrada de la aplicación
├── server.go           # Lógica del servidor HTTP
├── go.mod              # Módulo de Go
└── README.md           # Este archivo
```

## Notas

- La imagen usa Alpine Linux para minimizar el tamaño
- Se utiliza multi-stage build para optimizar la imagen final
- El servidor escucha en el puerto 80 (configurable para AWS)
- Compatible con AWS ECS, EC2, y otros servicios de contenedores
