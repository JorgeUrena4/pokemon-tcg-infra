#!/bin/bash
# Setup script for local development (API and Client run locally)

echo "🚀 Setting up Pokemon TCG Manager for local development"
echo ""

# Check if .env exists
if [ ! -f .env ]; then
    echo "📝 Creating .env file from .env.example..."
    cp .env.example .env
    echo "✅ .env created - please review and update if needed"
else
    echo "✅ .env already exists"
fi

echo ""
echo "🐘 Starting infrastructure services (PostgreSQL, Redis, Keycloak)..."
docker-compose up -d

echo ""
echo "⏳ Waiting for services to be healthy..."
sleep 10

echo ""
echo "✅ Infrastructure is ready!"
echo ""
echo "📋 Connection strings for local development:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Database:  postgresql://postgres:postgres@localhost:5432/pokemon_tcg"
echo "Redis:     redis://localhost:6379/0"
echo "Keycloak:  http://localhost:8080"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "🔧 Next steps:"
echo ""
echo "1. API Setup (in pokemon-tcg-api directory):"
echo "   cd ../pokemon-tcg-api"
echo "   python -m venv venv"
echo "   source venv/bin/activate  # On Windows: venv\\Scripts\\activate"
echo "   pip install -r requirements.txt"
echo "   python manage.py migrate"
echo "   python manage.py createsuperuser"
echo "   python manage.py runserver"
echo ""
echo "2. Client Setup (in pokemon-tcg-client directory):"
echo "   cd ../pokemon-tcg-client"
echo "   npm install"
echo "   npm run dev"
echo ""
echo "3. Access your services:"
echo "   Frontend:      http://localhost:3000"
echo "   API:           http://localhost:8000"
echo "   API Docs:      http://localhost:8000/api/docs/"
echo "   Keycloak:      http://localhost:8080 (admin/admin)"
echo ""
