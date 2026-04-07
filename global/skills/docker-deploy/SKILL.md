---
name: docker-deploy
description: Build, tag, and deploy Docker containers. Use when asked to containerize, deploy, or manage Docker images and services.
---

# Docker Deploy Workflow

## Build

1. **Verify Dockerfile** — read it first. Check base image, build stages, exposed ports, entrypoint.
2. **Build the image:**
   ```bash
   docker build -t <name>:<tag> .
   ```
3. **Use meaningful tags** — not just `latest`. Include version, git SHA, or date:
   ```bash
   docker build -t myapp:$(git rev-parse --short HEAD) .
   ```

## Test Locally

4. **Run the container:**
   ```bash
   docker run -d --name test -p 8080:8080 <name>:<tag>
   ```
5. **Verify it works:**
   ```bash
   docker logs test
   curl http://localhost:8080/health
   ```
6. **Clean up test:**
   ```bash
   docker stop test && docker rm test
   ```

## Push

7. **Tag for registry:**
   ```bash
   docker tag <name>:<tag> <registry>/<name>:<tag>
   ```
8. **Push:**
   ```bash
   docker push <registry>/<name>:<tag>
   ```

## Deploy

9. **Update the service** — method depends on platform:
   - Docker Compose: `docker compose pull && docker compose up -d`
   - Kubernetes: update image tag in manifest, `kubectl apply`
   - Cloud Run / ECS: update service with new image

10. **Verify deployment:**
    - Check container is running and healthy
    - Tail logs for errors
    - Hit health endpoint

## Rollback Plan

- Keep previous image tag available
- Document the rollback command before deploying
- If health checks fail, roll back immediately
