# Homelab Claude Code Template Configuration

## Template Overview

This template is optimized for selfhosted homelab environments. It emphasizes infrastructure-as-code, immutable infrastructure, and observability-first practices.

## Directory Structure

```
.
├── skills/              # Skill definitions (one per file)
│   ├── define/          # Catalog and inventory
│   ├── plan/            # Deployment planning
│   ├── build/           # Build and deploy
│   ├── verify/          # Validation and testing
│   ├── review/          # Security and quality
│   └── ship/            # Release and rollback
├── agents/              # Specialist personas
├── references/          # Checklists and templates
├── .claude/commands/    # Slash commands
├── hooks/               # Hook configurations
└── docs/                # Documentation
```

## Slash Commands

| Command | Purpose |
|---------|---------|
| `/inventory` | Catalog existing services and configurations |
| `/plan` | Plan deployments with risk assessment |
| `/deploy` | Apply configurations to target environment |
| `/verify` | Validate deployment success |
| `/monitor` | Set up monitoring and alerting |
| `/optimize` | Optimize resource usage |
| `/docs` | Generate documentation |

## Agent Personas

### devops-engineer
Focuses on infrastructure deployment, configuration management, and operational excellence.

### security-auditor
Reviews deployments for security vulnerabilities, compliance, and best practices.

### performance-tuner
Analyzes resource usage and recommends optimizations for cost and performance.

## Common Homelab Patterns

### Docker Compose Deployment
```
services:
  app:
    image: ghcr.io/user/app:latest
    restart: unless-stopped
    ports:
      - "8080:80"
    volumes:
      - ./data:/data
```

### Kubernetes Manifest Pattern
```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: app
spec:
  replicas: 2
  selector:
    matchLabels:
      app: app
  template:
    metadata:
      labels:
        app: app
    spec:
      containers:
      - name: app
        image: ghcr.io/user/app:latest
```

### Traefik Middleware
```yaml
http:
  middlewares:
    secure-headers:
      headers:
        customResponseHeaders:
          X-Frame-Options: DENY
          X-Content-Type-Options: nosniff
```

## Development Workflow

1. **Inventory**: Catalog existing services with `/inventory`
2. **Plan**: Design changes with `/plan` including risk assessment
3. **Deploy**: Apply changes with `/deploy` using incremental updates
4. **Verify**: Validate with `/verify` using smoke tests
5. **Monitor**: Set up monitoring with `/monitor`
6. **Optimize**: Refine with `/optimize` based on metrics

## Anti-Patterns to Avoid

- ❌ Manual config changes not in Git
- ❌ Running containers without restart policies
- ❌ Missing health checks
- ❌ No backup/restore strategy
- ❌ Exposing ports without Traefik/Tailscale
