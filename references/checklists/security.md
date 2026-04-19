# Security Checklist

Security review checklist for homelab deployments.

## Container Security

- [ ] No privileged containers (`--privileged` or `privileged: true`)
- [ ] No host network mode (`network_mode: host`)
- [ ] No host PID mode (`pid: host`)
- [ ] No host IPC mode (`ipc: host`)
- [ ] Read-only root filesystem where possible
- [ ] Non-root user specified
- [ ] No host mounts for sensitive paths

## Secrets Management

- [ ] No secrets in Dockerfile
- [ ] No secrets in Compose files
- [ ] No secrets in Kubernetes manifests
- [ ] Using Docker secrets or Kubernetes Secrets
- [ ] Secrets not in Git history
- [ ] Environment variables used with caution

## TLS/HTTPS

- [ ] HTTPS enforced externally
- [ ] Valid certificate (Let's Encrypt or other CA)
- [ ] HSTS headers configured
- [ ] SSL redirect configured
- [ ] TLS 1.2+ minimum
- [ ] Weak cipher suites disabled

## Network Security

- [ ] Minimal ports exposed
- [ ] Internal services not exposed to internet
- [ ] Network policies configured (Kubernetes)
- [ ] Traefik middlewares configured
- [ ] Rate limiting configured where needed

## Application Security

- [ ] Security headers configured:
  - [ ] X-Frame-Options: DENY
  - [ ] X-Content-Type-Options: nosniff
  - [ ] X-XSS-Protection
  - [ ] Content-Security-Policy
  - [ ] Strict-Transport-Security
- [ ] No directory listing enabled
- [ ] Error messages don't leak sensitive info

## Audit

- [ ] Security scan run (Trivy, Snyk, etc.)
- [ ] Penetration test performed
- [ ] Network scan performed
- [ ] Secrets scan performed
