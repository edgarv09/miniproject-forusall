#!/bin/bash

# Docker Setup Script for Leave Management System
# This script helps you get started with Docker Compose

set -e

echo "🐳 Setting up Leave Management System with Docker Compose..."

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    print_error "Docker is not installed. Please install Docker first."
    exit 1
fi

# Check if Docker Compose is installed
if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    print_error "Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

# Create .env file if it doesn't exist
if [ ! -f .env ]; then
    print_status "Creating .env file from template..."
    cp env.development .env
    print_success ".env file created"
else
    print_warning ".env file already exists, skipping creation"
fi

# Build the Docker image
print_status "Building Docker image..."
docker-compose build

# Start the services
print_status "Starting services..."
docker-compose up -d db redis

# Wait for database to be ready
print_status "Waiting for database to be ready..."
sleep 10

# Run database setup
print_status "Setting up database..."
docker-compose run --rm web bundle exec rails db:create
docker-compose run --rm web bundle exec rails db:migrate
docker-compose run --rm web bundle exec rails db:seed

# Start all services
print_status "Starting all services..."
docker-compose up -d

print_success "🎉 Docker setup completed successfully!"
echo ""
echo "📋 Available services:"
echo "  🌐 Rails App:     http://localhost:3000"
echo "  📊 pgAdmin:       http://localhost:5050 (admin@acme.io / admin123)"
echo "  🔴 Redis Commander: http://localhost:8081"
echo "  📧 MailHog:       http://localhost:8025"
echo "  ⚙️  Sidekiq Web:   http://localhost:4567 (when configured)"
echo ""
echo "🔑 Test credentials:"
echo "  Admin:    admin@acme.io / Secret123"
echo "  Manager:  manager@acme.io / Secret123"
echo "  Employee: employee@acme.io / Secret123"
echo ""
echo "📝 Useful commands:"
echo "  View logs:        docker-compose logs -f [service]"
echo "  Stop services:    docker-compose down"
echo "  Restart:          docker-compose restart [service]"
echo "  Shell access:     docker-compose exec web bash"
echo "  Run commands:     docker-compose run --rm web [command]"
