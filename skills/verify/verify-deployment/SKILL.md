# Verify Deployment

Validate that deployments are successful and services are healthy.

## When to Use

- After any deployment
- Before marking a release complete
- When troubleshooting issues

## Process

### Step 1: Verify Container/Pod Status

```bash
# Docker
docker compose ps
docker inspect --format='{{.State.Health.Status}}' myapp

# Kubernetes
kubectl get pods -l app=myapp
kubectl describe pod myapp-xxx
```

### Step 2: Check Service Health

```bash
# Docker Compose
docker compose logs myapp
curl http://localhost:8080/health

# Kubernetes
kubectl logs deployment/myapp
kubectl get endpoints myapp
```

### Step 3: Verify External Access

```bash
# Test via Traefik
curl -k https://myapp.example.com

# Check certificate
openssl s_client -connect myapp.example.com:443 -servername myapp.example.com
```

### Step 4: Run Smoke Tests

```bash
# Example smoke test script
curl -f http://localhost:8080/health || exit 1
curl -f http://localhost:8080/ready || exit 1
curl -f http://localhost:8080/ || exit 1
```

## Anti-Rationalizations

| Excuse | Response |
|--------|----------|
| "It's running, that's enough" | Running ≠ healthy or accessible |
| "I'll test later" | Issues found later cost more to fix |

## Verification Gates

- [ ] All containers/pods running
- [ ] Health checks passing
- [ ] Service endpoints responding
- [ ] External access working (if applicable)
- [ ] Smoke tests passing

## References

- [Kubernetes Health Checks](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/)
