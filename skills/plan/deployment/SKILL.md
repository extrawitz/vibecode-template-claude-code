# Plan Deployment

Plan infrastructure changes with risk assessment and rollback strategy.

## When to Use

- Use before deploying new services
- Use before modifying existing infrastructure
- Use when scaling applications

## Process

### Step 1: Define Requirements

```yaml
# deployment-plan.yaml
service: my-app
version: v1.2.3
environment: homelab
resources:
  cpu: 500m
  memory: 512Mi
replicas: 2
ports:
  - container: 8080
    host: 8080
    traefik: true
```

### Step 2: Risk Assessment

| Risk | Impact | Mitigation |
|------|--------|------------|
| Service downtime | High | Blue-green deployment |
| Config error | Medium | Preview config first |
| Resource exhaustion | High | Verify capacity first |

### Step 3: Design Deployment Strategy

| Scenario | Strategy |
|----------|----------|
| New service | Direct deploy |
| Minor update | Rolling update |
| Major version | Blue-green |
| Critical bug | Rollback plan ready |

### Step 4: Create Deployment Manifests

Generate appropriate manifests:
- Docker Compose for standalone
- Kubernetes Deployment + Service
- Traefik IngressRoute if external access needed

## Anti-Rationalizations

| Excuse | Response |
|--------|----------|
| "Just deploy it" | Unplanned deployments cause outages |
| "I'll fix it later" | Fixing later costs more |

## Verification Gates

- [ ] Requirements documented
- [ ] Risk assessment completed
- [ ] Rollback plan defined
- [ ] Config previewed

## References

- [Rolling Update docs](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#rolling-update-deployment)
- [Blue-Green Deployment](https://martinfowler.com/bliki/BlueGreenDeployment.html)
