# /plan

Plan infrastructure changes with risk assessment and deployment strategy.

## Purpose

Use `/plan` when you need to:
- Design new deployments
- Modify existing infrastructure
- Scale applications
- Before any significant change

## Process

1. **Gather Requirements**: Service name, version, resources needed
2. **Risk Assessment**: Identify potential issues and mitigations
3. **Design Strategy**: Choose deployment approach (rolling, blue-green)
4. **Create Manifests**: Generate Docker Compose or Kubernetes manifests
5. **Document**: Create deployment plan with rollback procedure

## Output

Creates a `deployment-plan/` directory with:
- `plan.yaml` - Deployment plan and requirements
- `manifests/` - Generated configuration files
- `risk-assessment.md` - Risk analysis and mitigations
- `rollback.md` - Rollback procedure

## Example

```
> /plan

What service are you deploying? myapp
What version? v1.2.3
Target environment? homelab
External access needed? yes

Analyzing requirements...
Planning deployment strategy...
Generating manifests...

Created deployment-plan/plan.yaml
Created deployment-plan/manifests/
Created deployment-plan/risk-assessment.md
```

## Related Skills

- `/inventory` - Review existing infrastructure
- `/deploy` - Execute the plan
- `/verify` - Validate after deployment
