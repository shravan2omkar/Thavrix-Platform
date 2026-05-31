# Deployment Guide

Production Setup:
- Use docker-compose.yml in thavrix-infra
- Configure Nginx reverse proxy for HTTPS
- Set environment variables in .env.production

CI/CD:
- Build Docker images
- Push to registry
- Deploy via docker compose pull && docker compose up -d
