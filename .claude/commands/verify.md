# /verify

Validate that deployments are successful and services are healthy.

## Purpose

Use `/verify` when you need to:
- Confirm deployment success
- Before marking release complete
- When troubleshooting issues
- After any infrastructure change

## Process

1. **Check Service Status**: Verify containers/pods are running
2. **Test Health Endpoints**: Confirm health checks pass
3. **Verify External Access**: Test routing and SSL
4. **Run Smoke Tests**: Basic functionality verification

## Output

- Health status report
- Verification results
- Any issues found
- Recommendations

## Example

```
> /verify

Checking service status...
- myapp: Running (healthy)
- redis: Running (healthy)

Testing health endpoints...
- http://localhost:8080/health: 200 OK
- http://localhost:8080/ready: 200 OK

Verifying external access...
- https://myapp.example.com: 200 OK
- SSL certificate: Valid

Smoke tests...
- Basic request: PASS
- Auth flow: PASS
- Data persistence: PASS

All verifications passed!
```

## Related Skills

- `/deploy` - Run after deployment
- `/monitor` - Set up ongoing monitoring
- `/optimize` - Optimize based on verification
