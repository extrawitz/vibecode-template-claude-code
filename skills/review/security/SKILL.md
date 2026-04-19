# Security Review

Review deployments for security vulnerabilities and best practices.

## When to Use

- Before deploying to production
- After configuration changes
- Periodic security audits

## Process

### Step 1: Check Container Security

```bash
# No privileged containers
docker ps --format '{{.Names}}' | xargs -I {} docker inspect {} --format '{{.HostConfig.Privileged}}'

# No host network
docker ps --format '{{.Names}}' | xargs -I {} docker inspect {} --format '{{.HostConfig.NetworkMode}}'

# No host PID
docker ps --format '{{.Names}}' | xargs -I {} docker inspect {} --format '{{.HostConfig.PidMode}}'
```

### Step 2: Review Configuration

| Check | Risk | Status |
|-------|------|--------|
| No hardcoded secrets | High | [ ] |
| No privileged mode | High | [ ] |
| No host network | High | [ ] |
| Read-only root fs | Medium | [ ] |
| Non-root user | Medium | [ ] |
| Health checks | Low | [ ] |

### Step 3: Check Traefik Security

```yaml
# Ensure proper middleware
http:
  middlewares:
    secure-headers:
      headers:
        sslRedirect: true
        stsSeconds: 31536000
        browserXssFilter: true
        contentTypeNosniff: true
        frameDeny: true
```

### Step 4: Review Network Exposure

```bash
# Check exposed ports
docker ps --format '{{.Names}}\t{{.Ports}}'

# Verify Traefik routes use HTTPS
kubectl get ingressroutes -A
```

## Anti-Rationalizations

| Excuse | Response |
|--------|----------|
| "It's just a homelab" | Homelabs are common attack targets |
| "I'll fix security later" | Security issues found later are costly |

## Verification Gates

- [ ] No privileged containers
- [ ] No hardcoded secrets
- [ ] HTTPS enforced externally
- [ ] Security headers configured
- [ ] Network exposure minimized

## References

- [Docker Security Best Practices](https://docs.docker.com/develop/security-best-practices/)
- [Kubernetes Security](https://kubernetes.io/docs/concepts/security/)
