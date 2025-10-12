class HealthController < ApplicationController
  # Skip authentication for health checks
  skip_before_action :verify_authenticity_token, if: -> { request.format.json? }

  def show
    db_status = database_status
    redis_stat = redis_status
    overall_status = (db_status == "connected" && redis_stat == "connected") ? "ok" : "error"
    health_status = {
      status: overall_status,
      timestamp: Time.current.iso8601,
      version: Rails.application.class.module_parent_name.downcase,
      environment: Rails.env,
      database: db_status,
      redis: redis_stat
    }

    render json: health_status, status: overall_status == "ok" ? 200 : 503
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
