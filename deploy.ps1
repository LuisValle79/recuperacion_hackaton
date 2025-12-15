Write-Host "=== Building Spring Boot Application ===" -ForegroundColor Green
./mvnw.cmd clean package -DskipTests

Write-Host "=== Building Docker Image ===" -ForegroundColor Green
docker build -t recuperacion:latest .

Write-Host "=== Starting Docker Compose ===" -ForegroundColor Green
docker-compose up -d

Write-Host "=== Checking Docker Compose Status ===" -ForegroundColor Green
docker-compose ps

Write-Host "=== Applying Kubernetes Resources ===" -ForegroundColor Green
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/mysql-deployment.yaml
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

Write-Host "=== Checking Kubernetes Resources ===" -ForegroundColor Green
kubectl get pods -n luisvalle-namespace
kubectl get services -n luisvalle-namespace

Write-Host "=== Creating Port Forward ===" -ForegroundColor Yellow
Write-Host "Run the following command to create port forward:"
Write-Host "kubectl port-forward -n luisvalle-namespace service/luisvalle-service 9094:8091" -ForegroundColor Cyan

Write-Host "=== Deployment Complete ===" -ForegroundColor Green
Write-Host "Local Spring Boot: http://localhost:8090/v1/api/student" -ForegroundColor Cyan
Write-Host "Docker Compose: http://localhost:8092/v1/api/student" -ForegroundColor Cyan
Write-Host "Kubernetes (after port-forward): http://localhost:9094/v1/api/student" -ForegroundColor Cyan