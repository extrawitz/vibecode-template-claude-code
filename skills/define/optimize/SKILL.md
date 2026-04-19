# Optimize Resources

Analyze and optimize resource usage for homelab services.

## When to Use

- When cluster resources are constrained
- Before adding new services
- Periodic capacity planning

## Process

### Step 1: Analyze Current Usage

```bash
# Docker
docker stats --no-stream

# Kubernetes
kubectl top pods
kubectl top nodes
```

### Step 2: Identify Optimization Opportunities

| Service | Current | Suggested | Impact |
|---------|---------|-----------|--------|
| Service A | 1024Mi | 512Mi | High |
| Service B | 500m | 250m | Medium |

### Step 3: Apply Optimizations

```yaml
# Updated resource limits
resources:
  requests:
    memory: "256Mi"
    cpu: "250m"
  limits:
    memory: "512Mi"
    cpu: "500m"
```

### Step 4: Verify Optimizations

```bash
# Check if services still function
kubectl describe pod <pod-name>

# Monitor resource usage
kubectl top pods
```

## Anti-Rationalizations

| Excuse | Response |
|--------|----------|
| "More is better" | Wasted resources cause capacity issues |
| "It works fine" | Workload may change; optimize proactively |

## Verification Gates

- [ ] Usage analyzed
- [ ] Optimizations applied
- [ ] Services still healthy
- [ ] Resource usage within limits

## References

- [Kubernetes Resource Management](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/)
