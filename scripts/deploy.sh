#!/bin/bash
set -e

APP_DIR="/opt/cicd-monitoring-cloud-pipeline"

cd "$APP_DIR"

docker compose -f compose.yml down
docker compose -f compose.yml up --build -d

docker ps
curl -f http://localhost
