# Monitoring Setup

Prometheus:
- Config file: prometheus.yml
- Scrapes metrics from thavrix-api at /metrics

Grafana:
- Dashboard JSON: thavrix-dashboard.json
- Import via Grafana UI â†’ Dashboards â†’ Import

Metrics:
- Requests per second
- API latency
- Database query counts
