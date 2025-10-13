FactoryBot.define do
  factory :approval do
    time_off_request { nil }
    actor { nil }
    action { "MyString" }
    comment { "MyText" }
  end
end
