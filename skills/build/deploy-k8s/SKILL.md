# Deploy to Kubernetes

Deploy services to Kubernetes clusters with proper manifests.

## When to Use

- For cluster deployments
- When scaling beyond single host
- For managed Kubernetes environments

## Process

### Step 1: Create Deployment Manifest

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: myapp
  namespace: default
  labels:
    app: myapp
spec:
  replicas: 2
  selector:
    matchLabels:
      app: myapp
  template:
    metadata:
      labels:
        app: myapp
    spec:
      containers:
      - name: myapp
        image: ghcr.io/username/myapp:latest
        ports:
        - containerPort: 8080
          protocol: TCP
        resources:
          requests:
            memory: "256Mi"
            cpu: "250m"
          limits:
            memory: "512Mi"
            cpu: "500m"
        env:
        - name: TZ
          value: "America/New_York"
        - name: ENV
          value: "production"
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

### Step 2: Create Service Manifest

```yaml
apiVersion: v1
kind: Service
metadata:
  name: myapp
  namespace: default
spec:
  selector:
    app: myapp
  ports:
  - protocol: TCP
    port: 80
    targetPort: 8080
  type: ClusterIP
```

### Step 3: Create IngressRoute (Traefik)

```yaml
apiVersion: traefik.io/v1alpha1
kind: IngressRoute
metadata:
  name: myapp
  namespace: default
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

### Step 4: Deploy

```bash
# Apply manifests
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
kubectl apply -f ingressroute.yaml

# Verify
kubectl get pods -l app=myapp
kubectl get svc myapp
kubectl get ingressroute myapp
```

## Anti-Rationalizations

| Excuse | Response |
|--------|----------|
| "No resource limits" | Pods can exhaust cluster resources |
| "No probes needed" | Kubernetes can't manage unhealthy pods |

## Verification Gates

- [ ] Deployment manifest created
- [ ] Service manifest created
- [ ] IngressRoute configured (external access)
- [ ] Resource requests/limits set
- [ ] Health probes configured
- [ ] Pods running and ready

## References

- [Kubernetes Deployments](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/)
- [Traefik Kubernetes Provider](https://doc.traefik.io/traefik/providers/kubernetes-ingress/)
