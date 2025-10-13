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
  Sidekiq::Web.use Rack::Auth::Basic do |username, password|
    ActiveSupport::SecurityUtils.secure_compare(username, ENV.fetch("SIDEKIQ_WEB_USERNAME", "admin")) &
      ActiveSupport::SecurityUtils.secure_compare(password, ENV.fetch("SIDEKIQ_WEB_PASSWORD", "password"))
  end
end
