# /optimize

Analyze and optimize resource usage for homelab services.

## Purpose

Use `/optimize` when you need to:
- Reduce resource consumption
- Improve performance
- Plan capacity
- Before adding new services

## Process

1. **Analyze Usage**: Review current resource usage
2. **Identify Opportunities**: Find optimization candidates
3. **Apply Changes**: Update resource limits and configs
4. **Verify**: Confirm optimizations worked

## Output

- Optimization recommendations
- Applied changes
- Resource usage report
- Cost estimates

## Example

```
> /optimize

Analyzing resource usage...
Service CPU Memory
myapp 200m/500m 256Mi/512Mi
redis 100m/200m 128Mi/256Mi
prometheus 500m/1000m 1Gi/2Gi

Identifying optimizations...
- myapp: Can reduce limits (250m/256Mi)
- redis: Can reduce limits (50m/64Mi)

Applying optimizations...
Updated myapp deployment
Updated redis deployment

Verifying...
- myapp: Running healthy at new limits
- redis: Running healthy at new limits

Optimization complete! Estimated savings: 30% CPU, 40% Memory
```

## Related Skills

- `/monitor` - Use metrics to guide optimization
- `/deploy` - Apply optimized configurations
