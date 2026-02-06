# Despliegue en AWS

Guía completa para desplegar la aplicación Hola Mundo en AWS.

## Opción 1: AWS ECS (Elastic Container Service)

### 1. Crear un repositorio en ECR (Elastic Container Registry)

```bash
# Crear repositorio
aws ecr create-repository --repository-name helloworld --region us-east-1

# Obtener credenciales de login
aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin <CUENTA_ID>.dkr.ecr.us-east-1.amazonaws.com
```

### 2. Construir y subir la imagen a ECR

```bash
# Construir la imagen
docker build -t helloworld:latest .

# Etiquetar la imagen
docker tag helloworld:latest <CUENTA_ID>.dkr.ecr.us-east-1.amazonaws.com/helloworld:latest

# Subir a ECR
docker push <CUENTA_ID>.dkr.ecr.us-east-1.amazonaws.com/helloworld:latest
```

### 3. Crear tarea en ECS

1. Ve a AWS ECS Console
2. Crea una nueva Task Definition
3. Configura:
   - Image URI: `<CUENTA_ID>.dkr.ecr.us-east-1.amazonaws.com/helloworld:latest`
   - Port: `80`
   - Memory: `512 MB`
   - CPU: `256`

### 4. Crear servicio

1. Crea un nuevo servicio en tu cluster ECS
2. Asigna la task definition creada
3. Configura el Load Balancer (ALB) en puerto 80
4. Configura Security Group permitiendo puerto 80

## Opción 2: AWS EC2 con Docker

### 1. Conectarse a la instancia EC2

```bash
ssh -i tu-llave.pem ec2-user@tu-instancia-ip
```

### 2. Instalar Docker

```bash
sudo yum update -y
sudo yum install docker -y
sudo systemctl start docker
sudo usermod -a -G docker ec2-user
```

### 3. Subir la imagen a ECR

```bash
# Autenticarse con ECR
aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin <CUENTA_ID>.dkr.ecr.us-east-1.amazonaws.com

# Ejecutar el contenedor
docker run -d -p 80:80 --name helloworld <CUENTA_ID>.dkr.ecr.us-east-1.amazonaws.com/helloworld:latest
```

## Opción 3: AWS App Runner

App Runner es la forma más simple de desplegar contenedores.

### 1. Sube la imagen a ECR (ver Opción 1, pasos 1-2)

### 2. Crear servicio en App Runner

1. Ve a AWS App Runner Console
2. Crea un nuevo servicio
3. Selecciona "Container Registry"
4. Ingresa la URI de ECR: `<CUENTA_ID>.dkr.ecr.us-east-1.amazonaws.com/helloworld:latest`
5. Configura:
   - Port: `80`
   - Networking: Public
6. Crea el servicio

AWS App Runner automáticamente asignará una URL pública.

## Configuración de Security Group

Para acceso HTTP en puerto 80:

```
Inbound Rules:
- Type: HTTP
- Protocol: TCP
- Port: 80
- Source: 0.0.0.0/0 (o tu IP específica)
```

## Monitoreo

### Ver logs en ECS
```bash
aws logs get-log-events --log-group-name /ecs/helloworld --log-stream-name ecs/helloworld/123abc
```

### Ver logs en EC2
```bash
docker logs -f helloworld
```

## Prueba de acceso

```bash
curl http://tu-url-aws
```

Debería responder con: `Hola Mundo`

## Notas importantes

- Reemplaza `<CUENTA_ID>` con tu AWS Account ID
- Reemplaza `us-east-1` con tu región preferida
- Asegúrate de que el Security Group permita tráfico en puerto 80
- Para HTTPS, configura un certificado SSL en el Load Balancer o CloudFront

## Solución de problemas

### Error: "failed to solve: lstat /go.sum: no such file or directory"

Si recibes este error al construir la imagen Docker, es porque el proyecto no tiene un archivo `go.sum`. 

**Solución**: El Dockerfile ya está configurado para manejar este caso automáticamente. Solo asegúrate de ejecutar:

```bash
docker build -t helloworld:latest .
```

El archivo `go.mod` es suficiente para compilar la aplicación.

