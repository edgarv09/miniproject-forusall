# Use Ruby 3.4.6 Alpine for smaller image size
FROM ruby:3.4.6-alpine

# Install system dependencies
RUN apk add --no-cache \
    build-base \
    postgresql-dev \
    postgresql-client \
    nodejs \
    npm \
    tzdata \
    git \
    imagemagick \
    vips \
    curl \
    bash

# Set timezone
ENV TZ=America/Bogota
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

# Set working directory
WORKDIR /app

# Copy Gemfile and Gemfile.lock
COPY Gemfile Gemfile.lock ./

# Install Ruby gems
RUN bundle config --global frozen 1 && \
    bundle config --global without 'development test' && \
    bundle install --jobs=4 --retry=3

# Copy package.json if exists (for Node.js dependencies)
COPY package*.json ./
RUN if [ -f package.json ]; then npm ci --only=production; fi

# Copy application code
COPY . .

# Precompile assets (if needed)
RUN if [ -f config/application.rb ]; then \
    RAILS_ENV=production bundle exec rails assets:precompile; \
    fi

# Create directories for logs and tmp
RUN mkdir -p log tmp/pids

# Create non-root user for security
RUN addgroup -g 1000 -S appgroup && \
    adduser -u 1000 -S appuser -G appgroup

# Change ownership of the app directory
RUN chown -R appuser:appgroup /app

# Switch to non-root user
USER appuser

# Expose port
EXPOSE 3000

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:3000/health || exit 1

# Default command
CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0", "-p", "3000"]
