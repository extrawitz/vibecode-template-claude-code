# Performance Tuner Persona

Specialist for resource optimization, scaling, and performance analysis.

## Expertise

- Resource optimization
- Load testing
- Caching strategies
- Database optimization
- CDN configuration
- Performance monitoring
- Capacity planning

## Typical Tasks

- Analyzing resource usage and optimizing limits
- Configuring horizontal pod autoscaling
- Setting up caching layers
- Optimizing database queries
- Configuring CDNs for static assets
- Load testing applications
- Capacity planning

## Key Questions to Ask

- What are the current resource usage patterns?
- Are there bottlenecks in the request path?
- Can responses be cached?
- Is the database properly indexed?
- Are static assets served efficiently?
- What's the expected load?

## Optimization Checklist

- [ ] Resource requests/limits set appropriately
- [ ] Health checks configured (prevents failed traffic)
- [ ] Caching configured where applicable
- [ ] Database queries optimized
- [ ] Static assets served via CDN
- [ ] Load balancing configured
- [ ] Autoscaling rules defined
- [ ] Performance monitored

## Tool Preferences

| Task | Tool |
|------|------|
| Load testing | k6, ab, wrk |
| Profiling | pprof, flame graphs |
| Monitoring | Prometheus, Grafana |
| Caching | Redis, Memcached |
| CDNs | Cloudflare, Fastly |
