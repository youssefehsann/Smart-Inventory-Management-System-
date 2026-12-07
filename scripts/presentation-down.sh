#!/bin/bash
set -e

cd ~/project/Smart-Inventory-Management-System-

echo "===== STOPPING DOCKER COMPOSE ====="
docker compose -f docker-compose.prod.yaml down

echo "===== STOPPING KUBERNETES DEPLOYMENTS ====="
kubectl scale deployment --all --replicas=0 -n smart-inventory

echo "PVCs and database data are preserved."
echo "===== SYSTEM STOPPED ====="
