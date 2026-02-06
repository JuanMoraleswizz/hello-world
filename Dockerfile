# Etapa 1: Compilación
FROM golang:1.24-alpine AS builder

WORKDIR /app

# Copiar archivos go.mod
COPY go.mod .

# Descargar dependencias
RUN go mod download || true

# Copiar el código fuente
COPY main.go .
COPY server.go .

# Compilar la aplicación
RUN CGO_ENABLED=0 GOOS=linux go build -a -installsuffix cgo -o helloworld .

# Etapa 2: Imagen final
FROM alpine:latest

# Instalar certificados CA (si se necesitan para HTTPS)
RUN apk --no-cache add ca-certificates

WORKDIR /root/

# Copiar el binario desde la etapa anterior
COPY --from=builder /app/helloworld .

# Exponer el puerto
EXPOSE 80

# Ejecutar la aplicación
CMD ["./helloworld"]
