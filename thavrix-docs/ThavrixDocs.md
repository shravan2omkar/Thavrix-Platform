---
title: "Thavrix Platform"
author: "Shravan"
date: "2026-05-31"
---

# Thavrix Platform

The Thavrix Platform is a full-stack enterprise-style application built with:
- Frontend: React + Vite
- Backend: Node.js + Express
- Database: PostgreSQL
- Containerization: Docker + Docker Compose
- Monitoring: Prometheus + Grafana

## Quick Start
Install Node.js and Docker Desktop, clone the repository, run `npm install` in `apps/thavrix-web` and `thavrix-api`, then from `thavrix-infra` run `docker compose up`.

### Access
- Frontend: http://localhost:5173  
- Backend API: http://localhost:4000  
- Grafana: http://localhost:3000  
- Prometheus: http://localhost:9090  

## Architecture Diagram
![Thavrix Architecture](architecture.png)

## Architecture Overview
### System Flow (ASCII Diagram)
[Frontend: React/Vite] ---> [Backend API: Node.js/Express] ---> [Database: PostgreSQL]
|                                |
|                                v
|-----------------------> [Prometheus Metrics] ---> [Grafana Dashboards]

### Folder Structure
thavrix-platform/
|-- apps/
|   `-- thavrix-web (React + Vite frontend)
|-- thavrix-api/ (Node.js backend)
|-- thavrix-db/ (PostgreSQL database)
|-- thavrix-infra/ (Docker Compose, Nginx configs)
|-- thavrix-monitoring/
|   |-- prometheus.yml
|   `-- thavrix-dashboard.json
`-- thavrix-docs/
    `-- ThavrixDocs.md

## Setup Guide
1. Install Node.js LTS and Docker Desktop  
2. Clone the repository  
3. Install dependencies:  
   - `cd apps/thavrix-web && npm install`  
   - `cd ../../thavrix-api && npm install`  
4. Configure `.env` files  
5. Start services:  
   - `cd ../thavrix-infra`  
   - `docker compose up`  
6. Verify endpoints:  
   - Frontend → http://localhost:5173  
   - Backend → http://localhost:4000  
   - Grafana → http://localhost:3000  
   - Prometheus → http://localhost:9090  

## Monitoring Setup
- **Prometheus**: config file `prometheus.yml`, scrapes metrics from `/metrics`  
- **Grafana**: dashboard JSON `thavrix-dashboard.json`, import via Grafana UI  
- **Metrics tracked**: requests/sec, API latency, DB query counts  

## Deployment Guide
- Use `docker-compose.yml` in `thavrix-infra`  
- Configure Nginx reverse proxy for HTTPS  
- Set environment variables in `.env.production`  
- CI/CD pipeline: build → push → deploy  

## API Reference
- **GET /api/products** → Returns all products  
- **POST /api/buy** → Processes a purchase  
- **GET /metrics** → Prometheus metrics endpoint  

Example Response:
```json
{
  "id": 1,
  "name": "Sample Product",
  "price": 99.99
}
