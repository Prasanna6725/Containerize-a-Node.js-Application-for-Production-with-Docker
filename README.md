# Node.js Docker Containerization

This project contains a minimal Node.js HTTP server and a production-ready multi-stage Docker build.

## Files

- `src/index.js` - HTTP server that listens on `PORT` and binds to `0.0.0.0`
- `.dockerignore` - reduces build context size and avoids local `node_modules`
- `Dockerfile` - multi-stage build using `npm ci`
- `docker-compose.yml` - development workflow with a `src/` bind mount

## Build

```bash
docker build -t your-username/node-app:1.0.0 .
```

## Run

```bash
docker run --rm -p 3000:3000 -e PORT=3000 your-username/node-app:1.0.0
```

Open http://localhost:3000 in your browser.

## Docker Compose Development

```bash
docker compose up --build
```

The compose file mounts `./src` into `/app/src` so code changes are reflected without rebuilding the image.

## Docker Hub

Public image URL: https://hub.docker.com/r/your-username/node-app

Replace `your-username` with the Docker Hub account that published the image.