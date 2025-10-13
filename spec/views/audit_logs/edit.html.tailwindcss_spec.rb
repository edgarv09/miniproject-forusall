require 'rails_helper'

RSpec.describe "audit_logs/edit", type: :view do
  let(:audit_log) {
    AuditLog.create!(
      actor: nil,
      entity_type: "MyString",
      entity_id: "",
      action: "MyString",
      metadata: ""
    )
  }

  before(:each) do
    assign(:audit_log, audit_log)
  end

  it "renders the edit audit_log form" do
    render

    assert_select "form[action=?][method=?]", audit_log_path(audit_log), "post" do

      assert_select "input[name=?]", "audit_log[actor_id]"

      assert_select "input[name=?]", "audit_log[entity_type]"

      assert_select "input[name=?]", "audit_log[entity_id]"

      assert_select "input[name=?]", "audit_log[action]"

      assert_select "input[name=?]", "audit_log[metadata]"
    end
  end
end
