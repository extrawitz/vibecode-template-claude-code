# Deploy with Docker

Deploy services using Docker Compose with proper configuration.

## When to Use

- For standalone Docker deployments
- For development environments
- For simple service deployments

## Process

### Step 1: Prepare Docker Compose

```yaml
version: '3.8'
services:
  myapp:
    image: ghcr.io/username/myapp:latest
    restart: unless-stopped
    container_name: myapp
    ports:
      - "8080:8080"
    volumes:
      - ./data:/app/data
      - ./config:/app/config
    environment:
      - TZ=${TZ}
      - ENV=${ENV}
    healthcheck:
      test: ["CMD", "curl", "-f", "http://localhost:8080/health"]
      interval: 30s
      timeout: 10s
      retries: 3
      start_period: 40s
```

### Step 2: Create .env File

```bash
# .env
TZ=America/New_York
ENV=production
```

### Step 3: Deploy

```bash
# Pull latest images
docker compose pull

# Stop existing services
docker compose down

# Start new services
docker compose up -d

# Verify health
docker compose ps
```

### Step 4: Configure Traefik (Optional)

```yaml
# Add to docker-compose.yml
labels:
  - "traefik.enable=true"
  - "traefik.http.routers.myapp.rule=Host(`myapp.example.com`)"
  - "traefik.http.routers.myapp.entrypoints=websecure"
  - "traefik.http.routers.myapp.tls.certresolver=le"
```

## Anti-Rationalizations

| Excuse | Response |
|--------|----------|
| "No health checks needed" | You won't know if service fails |
| "I'll fix restart policy later" | Containers die on reboot |

## Verification Gates

- [ ] Docker Compose validated
- [ ] Health check configured
- [ ] Restart policy set
- [ ] Traefik labels added (if needed)
- [ ] Services running and healthy

## References

- [Docker Compose Reference](https://docs.docker.com/compose/compose-file/)
- [Healthcheck docs](https://docs.docker.com/reference/dockerfile/#healthcheck)
