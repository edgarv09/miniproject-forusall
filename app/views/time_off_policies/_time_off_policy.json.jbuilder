json.extract! time_off_policy, :id, :time_off_type_id, :department_id, :yearly_allowance_days, :accrual_period, :accrual_rate_per_period, :allow_negative_balance, :effective_from, :effective_to, :created_at, :updated_at
json.url time_off_policy_url(time_off_policy, format: :json)
