# Traefik Reference

Common Traefik configurations for homelab routing.

## Docker Labels

```yaml
labels:
  # Enable Traefik
  - "traefik.enable=true"
  
  # HTTP router
  - "traefik.http.routers.myapp.rule=Host(`myapp.example.com`)"
  - "traefik.http.routers.myapp.entrypoints=websecure"
  
  # TLS
  - "traefik.http.routers.myapp.tls.certresolver=le"
  
  # Service
  - "traefik.http.services.myapp.loadbalancer.serverport=8080"
  
  # Middleware
  - "traefik.http.routers.myapp.middlewares=secure-headers,rate-limit"
```

## Kubernetes IngressRoute

```yaml
apiVersion: traefik.io/v1alpha1
kind: IngressRoute
metadata:
  name: myapp
spec:
  entryPoints:
    - websecure
  routes:
    - match: Host(`myapp.example.com`)
      kind: Rule
      services:
        - name: myapp
          port: 8080
```

## Common Middlewares

```yaml
# Security Headers
http:
  middlewares:
    secure-headers:
      headers:
        customResponseHeaders:
          X-Frame-Options: DENY
          X-Content-Type-Options: nosniff
          X-XSS-Protection: "1; mode=block"
        sslRedirect: true
        stsSeconds: 31536000
        browserXssFilter: true
        contentTypeNosniff: true
        frameDeny: true

# Rate Limiting
rate-limit:
  rateLimit:
    average: 100
    burst: 50

# Basic Auth
basic-auth:
  basicAuth:
    users:
      - "admin:$apr1$xyz$encrypted-password"

# Redirect
redirect-regex:
  redirectRegex:
    regex: https://(.*)\.old-domain\.com/(.*)
    replacement: https://${1}.new-domain.com/${2}
    permanent: true
```

## File-Based Configuration

```yaml
# traefik.yml
entryPoints:
  web:
    address: ":80"
    http:
      redirections:
        entryPoint:
          to: websecure
          scheme: https
  websecure:
    address: ":443"
    http:
      tls:
        certResolver: le

certificatesResolvers:
  le:
    acme:
      email: you@example.com
      storage: /letsencrypt/acme.json
      httpChallenge:
        entryPoint: web
```
