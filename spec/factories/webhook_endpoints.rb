FactoryBot.define do
  factory :webhook_endpoint do
    name { "MyString" }
    url { "MyString" }
    secret { "MyString" }
    active { false }
  end
end
