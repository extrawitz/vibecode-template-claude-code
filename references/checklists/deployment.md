# Deployment Checklist

Pre-deployment verification checklist for homelab services.

## Configuration

- [ ] Docker Compose or Kubernetes manifests created
- [ ] Environment variables configured (no secrets in code)
- [ ] Resource requests/limits set
- [ ] Health checks configured (liveness + readiness)
- [ ] Restart policy set (`unless-stopped` or `Always`)
- [ ] Volume mounts configured with proper permissions

## Security

- [ ] No privileged containers
- [ ] No hardcoded secrets
- [ ] HTTPS enforced (Traefik TLS or ingress TLS)
- [ ] Security headers configured (if applicable)
- [ ] Non-root user (where possible)
- [ ] No host network mode

## Networking

- [ ] Ports mapped correctly
- [ ] Traefik routing configured (if external access)
- [ ] DNS records pointing correctly
- [ ] Certificate resolver configured (Let's Encrypt)
- [ ] Firewall rules updated (if applicable)

## Monitoring

- [ ] Metrics endpoint exposed
- [ ] Prometheus scrape config updated
- [ ] Health check endpoint configured
- [ ] Logging configured (stdout/stderr)

## Testing

- [ ] Image built and tested locally
- [ ] Docker Compose up works
- [ ] Kubernetes apply works
- [ ] Service responds to requests
- [ ] Health endpoints return 200

## Rollback

- [ ] Previous version tagged
- [ ] Rollback procedure documented
- [ ] Rollback tested (in staging)
- [ ] Rollback command ready

## Post-Deployment

- [ ] Service running and healthy
- [ ] External access working (if applicable)
- [ ] Metrics being collected
- [ ] Logs visible
