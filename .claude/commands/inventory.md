# /inventory

Catalog all selfhosted applications and infrastructure in your homelab environment.

## Purpose

Use `/inventory` when you need to:
- Create a complete list of running services
- Document existing infrastructure
- Plan new deployments
- Audit your homelab setup

## Process

1. **Scan Docker/Compose**: Identify all Docker containers and Compose configurations
2. **Scan Kubernetes**: List all K8s resources across namespaces
3. **Catalog Routing**: Map Traefik routes and DNS
4. **Document**: Create inventory files for version control

## Output

Creates an `inventory/` directory with:
- `services.yaml` - Service catalog
- `infrastructure.yaml` - Infrastructure details
- `networking.yaml` - DNS and routing config

## Example

```
> /inventory

Scanning Docker containers...
Found 12 running containers

Scanning Kubernetes resources...
Found 45 resources across 3 namespaces

Cataloging Traefik routes...
Found 8 configured routes

Creating inventory files...
- inventory/services.yaml
- inventory/infrastructure.yaml
- inventory/networking.yaml
```

## Related Skills

- `/plan` - Use inventory data for planning
- `/deploy` - Deploy to documented infrastructure
