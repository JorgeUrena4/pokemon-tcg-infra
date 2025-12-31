# Pokemon TCG Manager - Infrastructure

Infrastructure orchestration for the Pokemon TCG inventory management system.

## Architecture

This repository contains Docker Compose configuration for running infrastructure services:

- **PostgreSQL** - Shared database for Django and Keycloak
- **Redis** - Cache and Celery message broker
- **Keycloak** - Authentication and authorization service

Optional (via Docker profiles):
- **Django API** - Backend REST API (from pokemon-tcg-api repo)
- **Celery** - Background task workers
- **React Client** - Frontend application (from pokemon-tcg-client repo)

## Prerequisites

- Docker & Docker Compose
- Git

For local development:
- Python 3.12+
- Node.js 20+

## Directory Structure

Clone all repositories into the same parent directory:

```bash
cd /path/to/workspace
git clone <pokemon-tcg-infra-url>
git clone <pokemon-tcg-api-url>
git clone <pokemon-tcg-client-url>
```

Expected structure:
```
workspace/
├── pokemon-tcg-infra/
├── pokemon-tcg-api/
└── pokemon-tcg-client/
```

## Development Workflows

### Option 1: Local Development (Recommended)

Run infrastructure in Docker, API and Client locally for fastest development.

**Quick Start (Windows):**
```bash
cd pokemon-tcg-infra
scripts\setup-local-dev.bat
```

**Quick Start (Mac/Linux):**
```bash
cd pokemon-tcg-infra
chmod +x scripts/setup-local-dev.sh
./scripts/setup-local-dev.sh
```

**Manual Setup:**

1. Start infrastructure:
```bash
cd pokemon-tcg-infra
cp .env.example .env
docker-compose up -d
```

2. Setup and run API:
```bash
cd ../pokemon-tcg-api
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt
cp .env.example .env
python manage.py migrate
python manage.py createsuperuser
python manage.py runserver
```

3. Setup and run Client:
```bash
cd ../pokemon-tcg-client
npm install
cp .env.example .env
npm run dev
```

**Benefits:**
- ⚡ Fastest development experience
- 🐛 Native IDE debugging
- 📦 Instant dependency installation
- 🔄 Hot module reloading

### Option 2: Full Docker Stack

Run everything in Docker (useful for testing full integration).

```bash
cd pokemon-tcg-infra
cp .env.example .env
docker-compose --profile fullstack up --build
```

**Benefits:**
- 🔒 Consistent environment
- 📦 No local Python/Node required
- 🚀 One command to start everything

**Note:** Still has hot-reloading via volume mounts, but slightly slower than native.

## Access Services

### Local Development Mode
- **Frontend**: http://localhost:3000 (npm run dev)
- **API**: http://localhost:8000 (python manage.py runserver)
- **API Docs**: http://localhost:8000/api/docs/
- **Keycloak**: http://localhost:8080 (admin/admin)
- **PostgreSQL**: localhost:5432
- **Redis**: localhost:6379

### Full Docker Mode
Same URLs, but all services run in containers.

## Common Commands

### Infrastructure Only (Default)

```bash
# Start infrastructure
docker-compose up -d

# View logs
docker-compose logs -f

# Stop infrastructure
docker-compose down

# Reset everything (WARNING: deletes data)
docker-compose down -v
```

### Full Stack (Docker)

```bash
# Start full stack
docker-compose --profile fullstack up -d

# View specific service logs
docker-compose logs -f api
docker-compose logs -f client

# Run Django commands
docker-compose exec api python manage.py migrate
docker-compose exec api python manage.py createsuperuser

# Run tests
docker-compose exec api pytest
docker-compose exec client npm test

# Rebuild after dependency changes
docker-compose --profile fullstack up -d --build api
```

### Local Development

```bash
# Infrastructure is already running via docker-compose
# In separate terminals:

# API
cd pokemon-tcg-api
source venv/bin/activate
python manage.py runserver

# Client
cd pokemon-tcg-client
npm run dev

# Celery worker (if needed)
cd pokemon-tcg-api
source venv/bin/activate
celery -A config worker -l info
```

## Repository Links

- API Backend: [pokemon-tcg-api](../pokemon-tcg-api)
- Frontend Client: [pokemon-tcg-client](../pokemon-tcg-client)
