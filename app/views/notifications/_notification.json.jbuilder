json.extract! notification, :id, :user_id, :time_off_request_id, :webhook_endpoint_id, :channel, :event_type, :payload, :status, :attempts, :last_error, :created_at, :updated_at
json.url notification_url(notification, format: :json)
