#!/bin/bash
set -e

cd ~/project/Smart-Inventory-Management-System-

echo "===== STARTING SMART INVENTORY ====="

echo "Starting Kubernetes deployments..."
kubectl scale deployment --all --replicas=1 -n smart-inventory

echo "Starting Docker Compose production stack..."
docker compose -f docker-compose.prod.yaml up -d --build

echo "===== CONTAINERS ====="
docker compose -f docker-compose.prod.yaml ps

echo "===== KUBERNETES ====="
kubectl get deployments,pods,services -n smart-inventory

echo "===== PRESENTATION URLS ====="
echo "Application: http://localhost"
echo "Grafana:     http://localhost:3000"
echo "Prometheus:  http://localhost:9090"
echo "Kubernetes:  http://localhost:3050"
echo "Jenkins:     http://localhost:8080"

echo "===== SYSTEM STARTED ====="
