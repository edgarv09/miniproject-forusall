FactoryBot.define do
  factory :time_off_request do
    user { nil }
    time_off_type { nil }
    status { "MyString" }
    start_date { "2025-10-12" }
    end_date { "2025-10-12" }
    days { "9.99" }
    reason { "MyText" }
    manager { nil }
    approved_at { "2025-10-12 19:01:50" }
    denied_at { "2025-10-12 19:01:50" }
    decision_comment { "MyText" }
    policy_snapshot { "" }
  end
end
