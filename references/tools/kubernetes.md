# Kubernetes Reference

Common kubectl commands and patterns for homelab deployments.

## Basic Commands

```bash
# Get resources
kubectl get pods
kubectl get services
kubectl get deployments
kubectl get all

# Describe resource
kubectl describe pod <pod-name>
kubectl describe deployment <deployment-name>

# View logs
kubectl logs <pod-name>
kubectl logs -f <pod-name>

# Execute in pod
kubectl exec -it <pod-name> -- /bin/sh

# Port forward
kubectl port-forward service/<service-name> 8080:80
```

## Apply/Update

```bash
# Apply manifest
kubectl apply -f manifest.yaml

# Delete resource
kubectl delete -f manifest.yaml

# Update deployment (image)
kubectl set image deployment/<name> <container>=<new-image>

# Rollback
kubectl rollout undo deployment/<name>
kubectl rollout status deployment/<name>

# Scale
kubectl scale deployment/<name> --replicas=3
```

## Debugging

```bash
# Check events
kubectl get events --sort-by='.lastTimestamp'

# Check pod status
kubectl get pods -o wide

# Check node status
kubectl get nodes

# Check resource usage
kubectl top pods
kubectl top nodes
```

## Common Patterns

```yaml
# Resource limits
resources:
  requests:
    memory: "256Mi"
    cpu: "250m"
  limits:
    memory: "512Mi"
    cpu: "500m"

# Health probes
livenessProbe:
  httpGet:
    path: /health
    port: 8080
  initialDelaySeconds: 30
  periodSeconds: 10

readinessProbe:
  httpGet:
    path: /ready
    port: 8080
  initialDelaySeconds: 5
  periodSeconds: 5
```

## Traefik IngressRoute

```yaml
apiVersion: traefik.io/v1alpha1
kind: IngressRoute
metadata:
  name: myapp
spec:
  entryPoints:
    - websecure
  routes:
    - match: Host(`myapp.example.com`)
      kind: Rule
      services:
        - name: myapp
          port: 80
      middlewares:
        - name: secure-headers
```
