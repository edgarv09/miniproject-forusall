class HealthController < ApplicationController
  # Skip authentication for health checks
  skip_before_action :verify_authenticity_token, if: -> { request.format.json? }

  def show
    health_status = {
      status: "ok",
      timestamp: Time.current.iso8601,
      version: Rails.application.class.module_parent_name.downcase,
      environment: Rails.env,
      database: database_status,
      redis: redis_status
    }

    render json: health_status, status: health_status[:status] == "ok" ? 200 : 503
  end

  private

  def database_status
    ActiveRecord::Base.connection.execute("SELECT 1")
    "connected"
  rescue => e
    Rails.logger.error "Database health check failed: #{e.message}"
    "disconnected"
  end

  def redis_status
    Redis.current.ping
    "connected"
  rescue => e
    Rails.logger.error "Redis health check failed: #{e.message}"
    "disconnected"
  end
end
