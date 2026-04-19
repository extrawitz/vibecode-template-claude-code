# Docker Reference

Common Docker commands and patterns for homelab development.

## Basic Commands

```bash
# Build image
docker build -t myapp:latest .

# Run container
docker run -d --name myapp -p 8080:8080 myapp:latest

# View logs
docker logs -f myapp

# Stop container
docker stop myapp

# Remove container
docker rm myapp

# View running containers
docker ps

# View all containers
docker ps -a
```

## Docker Compose

```bash
# Start services
docker compose up -d

# Stop services
docker compose down

# View logs
docker compose logs -f

# Restart service
docker compose restart myapp

# Scale service
docker compose up --scale myapp=3

# Rebuild and start
docker compose up -d --build
```

## Common Patterns

```yaml
# Health check
healthcheck:
  test: ["CMD", "curl", "-f", "http://localhost:8080/health"]
  interval: 30s
  timeout: 10s
  retries: 3
  start_period: 40s

# Restart policy
restart: unless-stopped

# Volume mount
volumes:
  - ./data:/app/data
  - type: volume
    source: myapp-data
    target: /data

# Environment
environment:
  - TZ=America/New_York
  - NODE_ENV=production
```

## Cleanup

```bash
# Remove stopped containers
docker container prune

# Remove unused images
docker image prune

# Remove all unused resources
docker system prune

# Remove everything (be careful!)
docker system prune -a --volumes
```
