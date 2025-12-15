#!/bin/bash

echo "=== Building Spring Boot Application ==="
./mvnw clean package -DskipTests

echo "=== Building Docker Image ==="
docker build -t recuperacion:latest .

echo "=== Starting Docker Compose ==="
docker-compose up -d

echo "=== Checking Docker Compose Status ==="
docker-compose ps

echo "=== Applying Kubernetes Resources ==="
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/mysql-deployment.yaml
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "=== Checking Kubernetes Resources ==="
kubectl get pods -n luisvalle-namespace
kubectl get services -n luisvalle-namespace

echo "=== Creating Port Forward ==="
echo "Run the following command to create port forward:"
echo "kubectl port-forward -n luisvalle-namespace service/luisvalle-service 9094:8091"

echo "=== Deployment Complete ==="
echo "Local Spring Boot: http://localhost:8090/v1/api/student"
echo "Docker Compose: http://localhost:8092/v1/api/student"
echo "Kubernetes (after port-forward): http://localhost:9094/v1/api/student"