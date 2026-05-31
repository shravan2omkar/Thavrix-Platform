# Architecture Overview

Components:
- Frontend (apps/thavrix-web): React UI served via Docker
- Backend (thavrix-api): Node.js/Express API with Prometheus metrics
- Database (thavrix-db): PostgreSQL with init.sql schema
- Monitoring (thavrix-monitoring): Prometheus scrapes metrics, Grafana visualizes dashboards

Flow:
Frontend â†’ Backend API â†’ Database
Backend â†’ Prometheus metrics â†’ Grafana dashboards
