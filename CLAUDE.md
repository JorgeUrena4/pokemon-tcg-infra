# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Purpose

Infrastructure orchestration repository for the Pokemon TCG Manager system. This repo contains Docker Compose configuration that orchestrates all services for local development.

## Multi-Repository Architecture

This project uses a multi-repo architecture:

- **pokemon-tcg-infra** (this repo) - Docker Compose orchestration
- **pokemon-tcg-api** - Django REST Framework backend
- **pokemon-tcg-client** - React + TypeScript frontend

All three repositories must be cloned as siblings in the same parent directory for Docker Compose to work correctly.

## Expected Directory Structure

```
workspace/
├── pokemon-tcg-infra/      (this repo)
├── pokemon-tcg-api/        (sibling repo)
└── pokemon-tcg-client/     (sibling repo)
```

## Services Architecture

The `docker-compose.yml` defines the following services:

- **postgres** - PostgreSQL 16 database (shared by Django and Keycloak)
- **redis** - Redis 7 for caching and Celery message broker
- **keycloak** - Keycloak 23 for authentication/authorization
- **api** - Django REST Framework API (builds from ../pokemon-tcg-api)
- **celery** - Celery worker for background tasks
- **client** - React frontend (builds from ../pokemon-tcg-client)

## Development Workflows

### Recommended: Local Development (Infrastructure Only)

By default, `docker-compose up` runs ONLY infrastructure services (PostgreSQL, Redis, Keycloak). The API and Client are meant to run locally for faster development.

```bash
# Start infrastructure
docker-compose up -d

# View logs
docker-compose logs -f

# Stop infrastructure
docker-compose down
```

Then run API and Client locally (see their respective repos).

### Alternative: Full Docker Stack

Use the `fullstack` profile to run everything in Docker:

```bash
# Start all services including API and Client
docker-compose --profile fullstack up -d

# View specific service logs
docker-compose logs -f api
docker-compose logs -f client

# Stop all services
docker-compose down
```

### Database Operations

```bash
# Run migrations
docker-compose exec api python manage.py migrate

# Create Django superuser
docker-compose exec api python manage.py createsuperuser

# Access PostgreSQL
docker-compose exec postgres psql -U postgres -d pokemon_tcg

# Access Django shell
docker-compose exec api python manage.py shell
```

### Service Management

```bash
# Restart specific service
docker-compose restart api

# Rebuild specific service
docker-compose up -d --build api

# Stop all services
docker-compose down

# Stop and remove volumes (WARNING: deletes data)
docker-compose down -v
```

### Testing

```bash
# Run Django tests
docker-compose exec api pytest

# Run frontend tests
docker-compose exec client npm test
```

## Development Workflow

### Local Development (Recommended)

1. Infrastructure runs in Docker (postgres, redis, keycloak)
2. API runs locally via `python manage.py runserver`
3. Client runs locally via `npm run dev`
4. Code changes reload instantly (native hot-reload)
5. Database migrations: `python manage.py migrate` (in API directory)

### Full Docker Development

1. Code changes in `pokemon-tcg-api` or `pokemon-tcg-client` automatically reload via volume mounts
2. Database schema changes: `docker-compose exec api python manage.py migrate`
3. New Python dependencies require rebuild: `docker-compose --profile fullstack up -d --build api`
4. New npm packages require rebuild: `docker-compose --profile fullstack up -d --build client`

## Environment Variables

Configuration is managed through `.env` file (copy from `.env.example`). Key variables:

- `POSTGRES_USER/POSTGRES_PASSWORD` - Database credentials
- `DJANGO_SECRET_KEY` - Django secret (change for production)
- `KEYCLOAK_ADMIN/KEYCLOAK_ADMIN_PASSWORD` - Keycloak admin credentials
- `VITE_*` - Frontend environment variables

## Port Mappings

- **3000** - React frontend
- **8000** - Django API
- **8080** - Keycloak admin console
- **5432** - PostgreSQL (exposed for local development tools)
- **6379** - Redis (exposed for local development tools)

## Keycloak Configuration

Keycloak runs in development mode. Access the admin console at http://localhost:8080 with credentials from `.env`.

Initial setup requires creating a realm named `pokemon-tcg` and configuring clients for the API and frontend.

## Important Notes

- The PostgreSQL init script creates multiple databases from the `POSTGRES_MULTIPLE_DATABASES` environment variable
- Services have health checks and proper dependency ordering
- Volume mounts enable hot-reloading for local development
- Production deployment would require separate Dockerfiles and configurations

## Troubleshooting

### Services won't start
- Ensure all three repos are cloned as siblings
- Check that ports 3000, 8000, 8080, 5432, 6379 are not in use
- Try `docker-compose down -v` and rebuild

### Database connection errors
- Wait for postgres health check to pass
- Check `DATABASE_URL` in service environment variables
- Verify database was created by init script

### Code changes not reflecting
- Check volume mounts in docker-compose.yml
- Restart the affected service
- For dependency changes, rebuild the service
