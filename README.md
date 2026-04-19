# Homelab Claude Code Template

A Claude Code template optimized for developing and managing selfhosted homelab applications.

## Overview

This template provides structured workflows for the homelab development lifecycle:

```
INVENTORY → PLAN → DEPLOY → VERIFY → MONITOR → OPTIMIZE
```

## What's Included

- **6 Skill Phases**: Inventory (catalog), Plan, Deploy, Verify, Monitor, Optimize
- **7 Slash Commands**: `/inventory`, `/plan`, `/deploy`, `/verify`, `/monitor`, `/optimize`, `/docs`
- **Agent Personas**: `devops-engineer`, `security-auditor`, `performance-tuner`
- **Reference Checklists**: Docker, Kubernetes, Traefik, Backup/Restore, Security

## Key Principles

- **Infrastructure as Code**: All configurations versioned and reproducible
- **Immutable Infrastructure**: Treat servers as disposable
- **Defense in Depth**: Security at every layer
- **Observability First**: Monitor before optimizing
- **Incremental Deployment**: Small, frequent changes

## Getting Started

### For Claude Code

```bash
# Add this template as a plugin
/plugin marketplace add <your-org>/homelab-template
```

### Manual Setup

1. Clone this repository
2. Copy skills to `~/.claude/skills/`
3. Copy commands to `~/.claude/commands/`
4. Add hooks from `hooks/` to your `.claude/settings.json`

## Skill Categories

| Phase | Purpose | Key Skills |
|-------|---------|------------|
| Inventory | Catalog existing services | `/inventory` |
| Plan | Design deployments | `/plan`, `/scale` |
| Deploy | Apply configurations | `/deploy`, `/rollback` |
| Verify | Validate deployments | `/verify`, `/smoke-test` |
| Monitor | Track performance | `/monitor`, `/alert` |
| Optimize | Improve efficiency | `/optimize`, `/cleanup` |

## Agent Personas

- **devops-engineer**: Infrastructure deployment and management
- **security-auditor**: Security review and compliance checks
- **performance-tuner**: Resource optimization and scaling

## Supported Tools

- Docker & Docker Compose
- Kubernetes (k8s)
- Traefik & Nginx
- Prometheus & Grafana
- Cloudflare Tunnel
- Tailscale
- Home Assistant
- Pi-hole

## License

MIT
