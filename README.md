# Student API - TRACK 1 (FRI)

## Descripción
API REST para gestión de estudiantes con Spring Boot, Docker Compose y Kubernetes.

## Estructura del Proyecto
- **Spring Boot**: API REST en puerto 8090
- **Docker Compose**: 3 servicios (app:8091, mysql:3306, nginx:8092)
- **Kubernetes**: Deployment y Service en namespace `luisvalle-namespace`

## Configuración de Base de Datos

El proyecto usa MySQL como base de datos:
- **Local**: MySQL en localhost:3306
- **Docker**: MySQL container en puerto 3306
- **Kubernetes**: MySQL deployment en el cluster

## Ejecución

### 1. Ejecución Local (Puerto 8090)
```bash
./mvnw spring-boot:run
```
Endpoint: http://localhost:8090/v1/api/student

### 2. Docker Compose
```bash
# Construir y ejecutar
./mvnw clean package -DskipTests
docker-compose up -d

# Verificar estado
docker-compose ps
```
Endpoints:
- App: http://localhost:8091/v1/api/student
- Nginx: http://localhost:8092/v1/api/student

### 3. Kubernetes
```bash
# Aplicar recursos
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

# Verificar
kubectl get pods -n luisvalle-namespace
kubectl get services -n luisvalle-namespace

# Port Forward
kubectl port-forward -n luisvalle-namespace service/luisvalle-service 9094:8091
```
Endpoint: http://localhost:9094/v1/api/student

### Script Automatizado
```bash
# Linux/Mac
chmod +x deploy.sh
./deploy.sh

# Windows
./deploy.ps1
```

## API Endpoints

### GET /v1/api/student
Obtener todos los estudiantes

### GET /v1/api/student/{id}
Obtener estudiante por ID

### GET /v1/api/student/dni/{dni}
Obtener estudiante por DNI

### POST /v1/api/student
Crear nuevo estudiante
```json
{
  "dni": "12345678",
  "firstName": "Juan",
  "lastName": "Pérez",
  "promotion": "2024-I",
  "date": "2024-01-15"
}
```

### PUT /v1/api/student/{id}
Actualizar estudiante

### DELETE /v1/api/student/{id}
Eliminar estudiante

## Verificación de Estado

### Docker Compose
```bash
docker-compose ps
```
Todos los servicios deben estar "Up"

### Kubernetes
```bash
kubectl get pods -n luisvalle-namespace
kubectl get services -n luisvalle-namespace
```

## Recursos Kubernetes
- **Namespace**: `luisvalle-namespace`
- **Deployment**: `luisvalle-deployment`
- **Service**: `luisvalle-service`