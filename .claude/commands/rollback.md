# /rollback

Revert to a previous version when a deployment fails.

## Purpose

Use `/rollback` when you need to:
- Recover from a failed deployment
- Fix issues discovered post-release
- Restore service after a bad configuration change

## Process

1. **Assess Issue**: Identify the problem and impact
2. **Find Previous Version**: Identify the last working version
3. **Execute Rollback**: Apply the previous configuration
4. **Verify**: Confirm service is healthy

## Output

- Rolled back deployment
- Verification status
- Any remaining issues

## Example

```
> /rollback

Assessing current issue...
- Service: myapp
- Problem: High error rate after v1.2.3 deployment

Finding previous version...
- Last working: v1.2.2

Executing rollback...
- Docker: Pulling v1.2.2
- Kubernetes: Rolling back deployment

Verifying...
- myapp v1.2.2: Running healthy
- Error rate: Normal

Rollback successful!
```

## Related Skills

- `/deploy` - The deployment to rollback
- `/verify` - Validate rollback success
