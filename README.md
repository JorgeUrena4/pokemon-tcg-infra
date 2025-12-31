# Pokemon TCG Manager - Infrastructure

Infrastructure orchestration for the Pokemon TCG inventory management system.

## Architecture

This repository contains Docker Compose configuration for running the entire Pokemon TCG stack locally:

- **PostgreSQL** - Shared database for Django and Keycloak
- **Redis** - Cache and Celery message broker
- **Keycloak** - Authentication and authorization service
- **Django API** - Backend REST API (from pokemon-tcg-api repo)
- **Celery** - Background task workers
- **React Client** - Frontend application (from pokemon-tcg-client repo)

## Prerequisites

- Docker & Docker Compose
- Git

## Setup

1. Clone all repositories into the same parent directory:

```bash
cd /path/to/workspace
git clone <pokemon-tcg-infra-url>
git clone <pokemon-tcg-api-url>
git clone <pokemon-tcg-client-url>
```

Expected directory structure:
```
workspace/
├── pokemon-tcg-infra/
├── pokemon-tcg-api/
└── pokemon-tcg-client/
```

2. Configure environment:

```bash
cd pokemon-tcg-infra
cp .env.example .env
# Edit .env with your settings
```

3. Start all services:

```bash
docker-compose up --build
```

## Access Services

- **Frontend**: http://localhost:3000
- **API**: http://localhost:8000
- **API Docs**: http://localhost:8000/api/docs/
- **Keycloak Admin**: http://localhost:8080
  - Username: admin
  - Password: admin (from .env)

## Common Commands

```bash
# Start all services
docker-compose up

# Start in background
docker-compose up -d

# Rebuild services
docker-compose up --build

# Stop all services
docker-compose down

# Stop and remove volumes
docker-compose down -v

# View logs
docker-compose logs -f [service-name]

# Execute commands in containers
docker-compose exec api python manage.py migrate
docker-compose exec api python manage.py createsuperuser
```

## Development Workflow

1. Make code changes in `pokemon-tcg-api` or `pokemon-tcg-client`
2. Changes automatically reload (volume mounts)
3. Run migrations: `docker-compose exec api python manage.py migrate`
4. Run tests: `docker-compose exec api pytest`

## Repository Links

- API Backend: [pokemon-tcg-api](../pokemon-tcg-api)
- Frontend Client: [pokemon-tcg-client](../pokemon-tcg-client)
