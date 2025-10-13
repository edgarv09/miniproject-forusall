FactoryBot.define do
  factory :time_off_policy do
    time_off_type { nil }
    department { nil }
    yearly_allowance_days { "9.99" }
    accrual_period { "MyString" }
    accrual_rate_per_period { "9.99" }
    allow_negative_balance { false }
    effective_from { "2025-10-12" }
    effective_to { "2025-10-12" }
  end
end
