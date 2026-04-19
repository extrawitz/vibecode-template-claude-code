# /monitor

Set up monitoring and alerting for homelab services.

## Purpose

Use `/monitor` when you need to:
- Configure Prometheus scraping
- Create Grafana dashboards
- Set up alerting rules
- Review current metrics

## Process

1. **Check Current State**: Review existing monitoring setup
2. **Configure Scrape**: Add service to Prometheus
3. **Create Dashboard**: Build Grafana dashboard
4. **Set Up Alerts**: Configure alerting rules

## Output

- Updated Prometheus configuration
- Grafana dashboards
- Alerting rules
- Monitoring documentation

## Example

```
> /monitor

Checking current monitoring setup...
Found Prometheus running
Found Grafana running

Configuring scraping for myapp...
Added job: myapp
Metrics endpoint: /metrics

Creating dashboard...
Dashboard: MyApp Overview

Setting up alerts...
Alert: HighErrorRate (warning)
Alert: ServiceDown (critical)

Monitoring configured for myapp!
```

## Related Skills

- `/deploy` - Set up monitoring during deployment
- `/verify` - Use metrics to verify health
