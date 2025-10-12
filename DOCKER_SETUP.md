# 🐳 Docker Setup for Leave Management System

This document provides comprehensive instructions for setting up and running the Leave Management System using Docker Compose.

## 📋 Prerequisites

- **Docker** (version 20.10 or higher)
- **Docker Compose** (version 2.0 or higher)
- **Git** (for cloning the repository)

## 🚀 Quick Start

### 1. Initial Setup

```bash
# Clone the repository (if not already done)
git clone <repository-url>
cd MiniProjectForUsAll

# Run the automated setup script
./docker-setup.sh
```

The setup script will:
- ✅ Check Docker installation
- ✅ Create environment files
- ✅ Build Docker images
- ✅ Start essential services (PostgreSQL, Redis)
- ✅ Set up the database (create, migrate, seed)
- ✅ Start all services

### 2. Access the Application

After setup completion, you can access:

| Service | URL | Credentials |
|---------|-----|-------------|
| 🌐 **Rails App** | http://localhost:3000 | See test credentials below |
| 📊 **pgAdmin** | http://localhost:5050 | admin@acme.io / admin123 |
| 🔴 **Redis Commander** | http://localhost:8081 | - |
| 📧 **MailHog** | http://localhost:8025 | - |

### 3. Test Credentials

```
Admin:    admin@acme.io / Secret123
Manager:  manager@acme.io / Secret123
Employee: employee@acme.io / Secret123
```

## 🛠️ Development Commands

Use the `docker-dev.sh` script for common development tasks:

```bash
# Start all services
./docker-dev.sh start

# Stop all services
./docker-dev.sh stop

# View logs
./docker-dev.sh logs

# Open Rails console
./docker-dev.sh console

# Run database migrations
./docker-dev.sh db:migrate

# Reset database (drop, create, migrate, seed)
./docker-dev.sh db:reset

# Run tests
./docker-dev.sh test

# Clean up everything
./docker-dev.sh clean

# Show help
./docker-dev.sh help
```

## 📊 Services Overview

### Core Services

| Service | Container | Purpose | Port |
|---------|-----------|---------|------|
| **Web** | `leave_management_web` | Rails application | 3000 |
| **Database** | `leave_management_db` | PostgreSQL 16 | 5432 |
| **Cache** | `leave_management_redis` | Redis 7 | 6379 |
| **Jobs** | `leave_management_sidekiq` | Background jobs | - |

### Development Tools

| Service | Container | Purpose | Port |
|---------|-----------|---------|------|
| **pgAdmin** | `leave_management_pgadmin` | Database management | 5050 |
| **Redis Commander** | `leave_management_redis_commander` | Redis management | 8081 |
| **MailHog** | `leave_management_mailhog` | Email testing | 1025 (SMTP), 8025 (Web) |

## 🔧 Configuration

### Environment Variables

The application uses environment variables for configuration. Key files:

- `env.example` - Template with all available variables
- `env.development` - Development-specific configuration
- `.env` - Local environment file (created by setup script)

### Database Configuration

Database connections are configured in `config/database.yml` to work with both:
- **Local development** (using local PostgreSQL)
- **Docker development** (using Docker Compose services)

### Redis Configuration

Redis is configured for:
- **Caching** (Rails cache store)
- **Session storage** (if configured)
- **Sidekiq job queue**

## 🐛 Troubleshooting

### Common Issues

#### 1. Port Already in Use

```bash
# Check what's using the port
lsof -i :3000

# Kill the process or use different ports
./docker-dev.sh stop
```

#### 2. Database Connection Issues

```bash
# Check if PostgreSQL is running
docker-compose ps db

# View database logs
docker-compose logs db

# Reset database
./docker-dev.sh db:reset
```

#### 3. Redis Connection Issues

```bash
# Check Redis status
docker-compose ps redis

# Test Redis connection
docker-compose exec redis redis-cli ping
```

#### 4. Container Build Issues

```bash
# Rebuild without cache
docker-compose build --no-cache

# Clean everything and rebuild
./docker-dev.sh clean
./docker-setup.sh
```

### Logs and Debugging

```bash
# View all logs
docker-compose logs

# View specific service logs
docker-compose logs web
docker-compose logs db
docker-compose logs redis
docker-compose logs sidekiq

# Follow logs in real-time
docker-compose logs -f web
```

### Shell Access

```bash
# Access Rails container
./docker-dev.sh shell

# Or directly
docker-compose exec web bash

# Run specific commands
docker-compose run --rm web bundle exec rails console
docker-compose run --rm web bundle exec rspec
```

## 🔄 Development Workflow

### 1. Daily Development

```bash
# Start your day
./docker-dev.sh start

# Check service status
./docker-dev.sh status

# View logs if needed
./docker-dev.sh logs
```

### 2. Making Changes

- **Code changes**: Automatically reflected (volume mounting)
- **Gem changes**: Rebuild container with `docker-compose build`
- **Database changes**: Run migrations with `./docker-dev.sh db:migrate`

### 3. Testing

```bash
# Run all tests
./docker-dev.sh test

# Run specific test file
docker-compose run --rm web bundle exec rspec spec/models/user_spec.rb
```

### 4. Database Management

```bash
# Create migration
docker-compose run --rm web bundle exec rails generate migration CreateUsers

# Run migrations
./docker-dev.sh db:migrate

# Reset database
./docker-dev.sh db:reset

# Access database directly
docker-compose exec db psql -U postgres -d leave_management_system_development
```

## 📦 Production Considerations

### Security

- Change all default passwords
- Use environment-specific secrets
- Enable SSL/TLS
- Configure proper firewall rules

### Performance

- Use multi-stage Docker builds
- Optimize image layers
- Configure proper resource limits
- Use production-grade database settings

### Monitoring

- Set up health checks
- Configure logging aggregation
- Monitor resource usage
- Set up alerting

## 🆘 Getting Help

If you encounter issues:

1. **Check logs**: `./docker-dev.sh logs`
2. **Verify services**: `./docker-dev.sh status`
3. **Clean and restart**: `./docker-dev.sh clean && ./docker-setup.sh`
4. **Check Docker resources**: `docker system df`
5. **Review this documentation**

## 📝 Additional Resources

- [Docker Compose Documentation](https://docs.docker.com/compose/)
- [Rails Docker Guide](https://docs.docker.com/compose/rails/)
- [PostgreSQL Docker Image](https://hub.docker.com/_/postgres)
- [Redis Docker Image](https://hub.docker.com/_/redis)
