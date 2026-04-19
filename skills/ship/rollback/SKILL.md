# Rollback Deployment

Revert to a previous version when a deployment fails.

## When to Use

- When a deployment causes issues
- When bugs are discovered post-release
- When configuration changes break services

## Process

### Step 1: Assess the Issue

```bash
# Check service status
docker compose ps
kubectl get pods

# Check recent logs
docker compose logs --tail=50 myapp
kubectl logs --tail=50 deployment/myapp
```

### Step 2: Identify Rollback Target

```bash
# Docker - check image history
docker images myapp

# Kubernetes - check deployment history
kubectl rollout history deployment/myapp
```

### Step 3: Execute Rollback

```bash
# Docker Compose
docker compose down
docker compose pull myapp:v1.2.2  # Previous version
docker compose up -d

# Kubernetes
kubectl rollout undo deployment/myapp
kubectl rollout status deployment/myapp
```

### Step 4: Verify Rollback

```bash
# Verify version
docker inspect myapp --format='{{.Image}}'
kubectl describe deployment/myapp | grep Image

# Check health
curl http://localhost:8080/health
```

## Anti-Rationalizations

| Excuse | Response |
|--------|----------|
| "Let me fix it first" | Fixing while broken risks more issues |
| "I don't have previous version" | Always tag and store images |

## Verification Gates

- [ ] Issue confirmed
- [ ] Previous version identified
- [ ] Rollback executed
- [ ] Service healthy after rollback
- [ ] Version confirmed correct

## References

- [Kubernetes Rollback](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#rolling-back-a-deployment)
