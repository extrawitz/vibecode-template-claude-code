# /deploy

Deploy services using Docker or Kubernetes with proper configuration.

## Purpose

Use `/deploy` when you need to:
- Deploy new services
- Update existing services
- Apply configuration changes
- Scale applications

## Process

1. **Validate Configuration**: Check manifests and config files
2. **Deploy**: Apply to target environment
3. **Verify**: Check deployment success
4. **Document**: Record deployment details

## Output

- Deployed services
- Updated infrastructure
- Deployment logs
- Verification status

## Example

```
> /deploy

Validating configuration...
Found docker-compose.yml

Deploying with Docker Compose...
Pulling latest images...
Starting services...
Verifying health...

Deployment successful!
- myapp: Running on port 8080
- redis: Running on port 6379
```

## Related Skills

- `/plan` - Review deployment plan first
- `/verify` - Validate deployment success
- `/rollback` - If deployment fails
