json.extract! leave_balance, :id, :user_id, :time_off_type_id, :period_start, :period_end, :opening_balance, :accrued, :used, :remaining, :created_at, :updated_at
json.url leave_balance_url(leave_balance, format: :json)
