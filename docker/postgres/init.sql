-- PostgreSQL initialization script for Leave Management System
-- This script runs when the PostgreSQL container is first created

-- Create extensions that might be useful
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pg_trgm";

-- Set timezone
SET timezone = 'America/Bogota';

-- Create additional databases if needed
-- CREATE DATABASE leave_management_system_test;
-- CREATE DATABASE leave_management_system_production;

-- Grant permissions
GRANT ALL PRIVILEGES ON DATABASE leave_management_system_development TO postgres;
