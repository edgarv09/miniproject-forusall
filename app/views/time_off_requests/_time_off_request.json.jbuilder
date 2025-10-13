json.extract! time_off_request, :id, :user_id, :time_off_type_id, :status, :start_date, :end_date, :days, :reason, :manager_id, :approved_at, :denied_at, :decision_comment, :policy_snapshot, :created_at, :updated_at
json.url time_off_request_url(time_off_request, format: :json)
