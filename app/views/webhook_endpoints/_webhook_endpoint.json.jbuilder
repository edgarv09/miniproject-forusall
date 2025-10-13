json.extract! webhook_endpoint, :id, :name, :url, :secret, :active, :created_at, :updated_at
json.url webhook_endpoint_url(webhook_endpoint, format: :json)
