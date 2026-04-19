# Inventory Homelab Services

Catalog all selfhosted applications and infrastructure in your homelab environment.

## When to Use

- Use this skill when setting up a new homelab template
- Use when auditing existing deployments
- Use before planning infrastructure changes

## Process

### Step 1: Identify Docker/Compose Services

Scan for running Docker containers and Docker Compose configurations:

```bash
# List running containers
docker ps -a --format "table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}"

# Find docker-compose files
find / -name "docker-compose.yml" -o -name "compose.yml" 2>/dev/null
```

### Step 2: Identify Kubernetes Resources

```bash
# List all resources across namespaces
kubectl get all --all-namespaces
kubectl get crds
```

### Step 3: Catalog Traefik/Routing

```bash
# Traefik middlewares and routers
kubectl get middlewares,traefikservices,routes -n traefik
```

### Step 4: Document Configuration

Create a `inventory/` directory with:
- `services.yaml` - Service catalog
- `infrastructure.yaml` - Infrastructure details
- `networking.yaml` - DNS and routing config

## Anti-Rationalizations

| Excuse | Response |
|--------|----------|
| "I know my setup by heart" | Memory fails; documentation enables automation |
| "It takes too long" | Inventory is one-time setup; saves hours later |

## Verification Gates

- [ ] All running services are documented
- [ ] Docker Compose files are versioned
- [ ] Network routes are mapped
- [ ] Credentials are noted (not stored in inventory)

## References

- [Docker CLI docs](https://docs.docker.com/reference/cli/)
- [Kubectl docs](https://kubernetes.io/docs/reference/kubectl/)
