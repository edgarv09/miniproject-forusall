FactoryBot.define do
  factory :time_off_type do
    key { "MyString" }
    name { "MyString" }
    paid { false }
    requires_approval { false }
  end
end
