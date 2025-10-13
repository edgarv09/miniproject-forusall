require "sidekiq/web"
require "yaml"
require "erb"

# Load YAML configuration if present
sidekiq_config_path = Rails.root.join("config", "sidekiq.yml")
sidekiq_config = if File.exist?(sidekiq_config_path)
                   YAML.safe_load(ERB.new(File.read(sidekiq_config_path)).result) || {}
                 else
                   {}
                 end

redis_url = ENV.fetch("REDIS_URL", "redis://localhost:6379/1")

Sidekiq.configure_server do |config|
  config.redis = { url: redis_url }

  # Apply concurrency from YAML or ENV
  concurrency = sidekiq_config["concurrency"] || ENV["SIDEKIQ_CONCURRENCY"]
  if concurrency
    Sidekiq.options[:concurrency] = concurrency.to_i
  end
end

Sidekiq.configure_client do |config|
  config.redis = { url: redis_url }
end

# Optional: Protect Sidekiq Web UI with basic auth in non-development environments.
# Mounting is handled in routes, but it's convenient to have a default protection here.
if Rails.env.production?
  sidekiq_web_username = ENV.fetch("SIDEKIQ_WEB_USERNAME", "admin")
  sidekiq_web_password = ENV["SIDEKIQ_WEB_PASSWORD"]
  if sidekiq_web_password.nil? || sidekiq_web_password.empty?
    raise "SIDEKIQ_WEB_PASSWORD environment variable must be set in production for Sidekiq Web UI protection"
  end
  Sidekiq::Web.use Rack::Auth::Basic do |username, password|
    ActiveSupport::SecurityUtils.secure_compare(username, sidekiq_web_username) &
      ActiveSupport::SecurityUtils.secure_compare(password, sidekiq_web_password)
  end
end
