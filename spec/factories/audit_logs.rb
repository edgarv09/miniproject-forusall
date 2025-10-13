FactoryBot.define do
  factory :audit_log do
    actor { nil }
    entity_type { "MyString" }
    entity_id { "" }
    action { "MyString" }
    metadata { "" }
  end
end
