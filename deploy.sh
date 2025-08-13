#!/bin/bash

# Django Load Balancer Demo - Production Deployment Script
# This script sets up and deploys the application in production

set -e

echo "🚀 Starting Django Load Balancer Demo deployment..."

# Check if virtual environment exists
if [ ! -d "venv" ]; then
    echo "📦 Creating virtual environment..."
    python3 -m venv venv
fi

# Activate virtual environment
echo "🔧 Activating virtual environment..."
source venv/bin/activate

# Install dependencies
echo "📚 Installing dependencies..."
pip install -r requirements.txt

# Set production environment variables
export DJANGO_SETTINGS_MODULE=django_lb_demo.production
export DJANGO_SECRET_KEY=$(python -c "import secrets; print(secrets.token_urlsafe(50))")
export DJANGO_ALLOWED_HOSTS="localhost,127.0.0.1"

# Create logs directory
mkdir -p logs

# Run database migrations
echo "🗄️ Running database migrations..."
python manage.py migrate

# Collect static files
echo "📁 Collecting static files..."
python manage.py collectstatic --noinput

# Create production settings file
echo "⚙️ Creating production settings..."
cat > .env << EOF
DJANGO_SETTINGS_MODULE=django_lb_demo.production
DJANGO_SECRET_KEY=$DJANGO_SECRET_KEY
DJANGO_ALLOWED_HOSTS=localhost,127.0.0.1
GUNICORN_BIND=0.0.0.0:8000
GUNICORN_WORKERS=3
EOF

echo "✅ Deployment completed successfully!"
echo "🔑 Generated secret key: $DJANGO_SECRET_KEY"
echo "🌐 Application will be available at: http://localhost:8000"
echo ""
echo "To start the application:"
echo "  source venv/bin/activate"
echo "  gunicorn --config gunicorn.conf.py django_lb_demo.wsgi:application"
echo ""
echo "Or use Docker:"
echo "  docker-compose up -d"
