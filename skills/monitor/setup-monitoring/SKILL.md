# Setup Monitoring

Configure Prometheus, Grafana, and alerting for homelab services.

## When to Use

- For new service deployments
- When existing monitoring is insufficient
- When adding alerting capabilities

## Process

### Step 1: Enable Service Metrics

Add metrics endpoint to service:
```yaml
# Docker Compose labels
labels:
  - "traefik.enable=true"
  - "traefik.http.services.myapp.loadbalancer.serverport=8080"

# Or in Kubernetes Service
annotations:
  prometheus.io/scrape: "true"
  prometheus.io/port: "8080"
  prometheus.io/path: "/metrics"
```

### Step 2: Configure Prometheus Scrape

```yaml
# Add to prometheus.yml
- job_name: 'myapp'
  static_configs:
    - targets: ['myapp:8080']
```

### Step 3: Create Grafana Dashboard

```json
{
  "dashboard": {
    "title": "MyApp Overview",
    "panels": [
      {
        "title": "Request Rate",
        "targets": [
          {
            "expr": "rate(http_requests_total[5m])"
          }
        ]
      }
    ]
  }
}
```

### Step 4: Set Up Alerting

```yaml
# prometheus-alerts.yaml
groups:
  - name: myapp-alerts
    rules:
      - alert: HighErrorRate
        expr: rate(http_errors_total[5m]) > 0.01
        for: 5m
        labels:
          severity: warning
      - alert: ServiceDown
        expr: up{job="myapp"} == 0
        for: 1m
        labels:
          severity: critical
```

## Anti-Rationalizations

| Excuse | Response |
|--------|----------|
| "No monitoring needed" | You won't know when things break |
| "I'll set it up later" | Setting up later means no data for past issues |

## Verification Gates

- [ ] Service exposes metrics endpoint
- [ ] Prometheus scrapes the service
- [ ] Grafana dashboards created
- [ ] Alerting rules configured
- [ ] Alerts tested

## References

- [Prometheus Scraping](https://prometheus.io/docs/prometheus/latest/configuration/configuration/#scrape_config)
- [Grafana Docs](https://grafana.com/docs/)
