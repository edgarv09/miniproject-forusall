#!/bin/bash

# Docker Development Helper Script
# Quick commands for common development tasks

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Function to show help
show_help() {
    echo "🐳 Docker Development Helper for Leave Management System"
    echo ""
    echo "Usage: ./docker-dev.sh [command]"
    echo ""
    echo "Commands:"
    echo "  start       Start all services"
    echo "  stop        Stop all services"
    echo "  restart     Restart all services"
    echo "  build       Build Docker images"
    echo "  logs        Show logs for all services"
    echo "  shell       Open shell in web container"
    echo "  console     Open Rails console"
    echo "  db:reset    Reset database (drop, create, migrate, seed)"
    echo "  db:migrate  Run database migrations"
    echo "  db:seed     Seed the database"
    echo "  test        Run tests"
    echo "  clean       Clean up containers and volumes"
    echo "  status      Show status of all services"
    echo "  help        Show this help message"
    echo ""
}

# Function to check if services are running
check_services() {
    if ! docker-compose ps | grep -q "Up"; then
        print_error "No services are running. Run './docker-dev.sh start' first."
        exit 1
    fi
}

# Main script logic
case "${1:-help}" in
    start)
        print_status "Starting all services..."
        docker-compose up -d
        print_success "All services started"
        ;;

    stop)
        print_status "Stopping all services..."
        docker-compose down
        print_success "All services stopped"
        ;;

    restart)
        print_status "Restarting all services..."
        docker-compose restart
        print_success "All services restarted"
        ;;

    build)
        print_status "Building Docker images..."
        docker-compose build
        print_success "Docker images built"
        ;;

    logs)
        print_status "Showing logs for all services..."
        docker-compose logs -f
        ;;

    shell)
        check_services
        print_status "Opening shell in web container..."
        docker-compose exec web bash
        ;;

    console)
        check_services
        print_status "Opening Rails console..."
        docker-compose exec web bundle exec rails console
        ;;

    db:reset)
        check_services
        print_status "Resetting database..."
        docker-compose run --rm web bundle exec rails db:drop
        docker-compose run --rm web bundle exec rails db:create
        docker-compose run --rm web bundle exec rails db:migrate
        docker-compose run --rm web bundle exec rails db:seed
        print_success "Database reset completed"
        ;;

    db:migrate)
        check_services
        print_status "Running database migrations..."
        docker-compose run --rm web bundle exec rails db:migrate
        print_success "Database migrations completed"
        ;;

    db:seed)
        check_services
        print_status "Seeding database..."
        docker-compose run --rm web bundle exec rails db:seed
        print_success "Database seeded"
        ;;

    test)
        check_services
        print_status "Running tests..."
        docker-compose run --rm web bundle exec rspec
        ;;

    clean)
        print_status "Cleaning up containers and volumes..."
        docker-compose down -v --remove-orphans
        docker system prune -f
        print_success "Cleanup completed"
        ;;

    status)
        print_status "Service status:"
        docker-compose ps
        ;;

    help|*)
        show_help
        ;;
esac
