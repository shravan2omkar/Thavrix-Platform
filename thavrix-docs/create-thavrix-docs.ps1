# Path to docs folder
$docsPath = "C:\Users\shrav\Desktop\thavrix-platform\thavrix-docs"

# Ensure folder exists
if (!(Test-Path $docsPath)) {
    New-Item -ItemType Directory -Path $docsPath
}

# Define files and contents
$files = @{
"README.md" = @"
# Thavrix Platform

The Thavrix Platform is a full-stack enterprise-style application built with:
- Frontend: React + Vite
- Backend: Node.js + Express
- Database: PostgreSQL
- Containerization: Docker + Docker Compose
- Monitoring: Prometheus + Grafana

## Quick Start
Install Node.js and Docker Desktop, clone the repository, run npm install in apps/thavrix-web and thavrix-api, then from thavrix-infra run docker compose up.

## Access
- Frontend: http://localhost:5173
- Backend API: http://localhost:4000
- Grafana: http://localhost:3000
- Prometheus: http://localhost:9090
"@

"architecture.md" = @"
# Architecture Overview

Components:
- Frontend (apps/thavrix-web): React UI served via Docker
- Backend (thavrix-api): Node.js/Express API with Prometheus metrics
- Database (thavrix-db): PostgreSQL with init.sql schema
- Monitoring (thavrix-monitoring): Prometheus scrapes metrics, Grafana visualizes dashboards

Flow:
Frontend → Backend API → Database
Backend → Prometheus metrics → Grafana dashboards
"@

"setup-guide.md" = @"
# Setup Guide

1. Install Node.js LTS and Docker Desktop
2. Clone the repository
3. Install dependencies:
   cd apps/thavrix-web && npm install
   cd ../../thavrix-api && npm install
4. Configure .env files
5. Start services:
   cd ../thavrix-infra
   docker compose up
6. Verify endpoints:
   Frontend: http://localhost:5173
   Backend: http://localhost:4000
   Grafana: http://localhost:3000
   Prometheus: http://localhost:9090
"@

"monitoring.md" = @"
# Monitoring Setup

Prometheus:
- Config file: prometheus.yml
- Scrapes metrics from thavrix-api at /metrics

Grafana:
- Dashboard JSON: thavrix-dashboard.json
- Import via Grafana UI → Dashboards → Import

Metrics:
- Requests per second
- API latency
- Database query counts
"@

"deployment.md" = @"
# Deployment Guide

Production Setup:
- Use docker-compose.yml in thavrix-infra
- Configure Nginx reverse proxy for HTTPS
- Set environment variables in .env.production

CI/CD:
- Build Docker images
- Push to registry
- Deploy via docker compose pull && docker compose up -d
"@

"api-reference.md" = @"
# API Reference

Endpoints:
GET /api/products → Returns all products
POST /api/buy → Processes a purchase
GET /metrics → Prometheus metrics endpoint

Example Response:
{
  "id": 1,
  "name": "Sample Product",
  "price": 99.99
}
"@
}

# Write files
foreach ($file in $files.Keys) {
    $path = Join-Path $docsPath $file
    $files[$file] | Out-File -FilePath $path -Encoding UTF8
    Write-Host "Created $path"
}
