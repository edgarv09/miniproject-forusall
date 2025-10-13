FactoryBot.define do
  factory :leave_balance do
    user { nil }
    time_off_type { nil }
    period_start { "2025-10-12" }
    period_end { "2025-10-12" }
    opening_balance { "9.99" }
    accrued { "9.99" }
    used { "9.99" }
    remaining { "9.99" }
  end
end
