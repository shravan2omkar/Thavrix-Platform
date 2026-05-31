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
