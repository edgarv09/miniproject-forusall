FactoryBot.define do
  factory :notification do
    user { nil }
    time_off_request { nil }
    webhook_endpoint { nil }
    channel { "MyString" }
    event_type { "MyString" }
    payload { "" }
    status { "MyString" }
    attempts { 1 }
    last_error { "MyText" }
  end
end
