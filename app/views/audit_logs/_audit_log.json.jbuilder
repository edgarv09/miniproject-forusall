json.extract! audit_log, :id, :actor_id, :entity_type, :entity_id, :action, :metadata, :created_at, :updated_at
json.url audit_log_url(audit_log, format: :json)
