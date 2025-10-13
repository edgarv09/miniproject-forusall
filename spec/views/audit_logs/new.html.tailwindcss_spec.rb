require 'rails_helper'

RSpec.describe "audit_logs/new", type: :view do
  before(:each) do
    assign(:audit_log, AuditLog.new(
      actor: nil,
      entity_type: "MyString",
      entity_id: "",
      action: "MyString",
      metadata: ""
    ))
  end

  it "renders new audit_log form" do
    render

    assert_select "form[action=?][method=?]", audit_logs_path, "post" do

      assert_select "input[name=?]", "audit_log[actor_id]"

      assert_select "input[name=?]", "audit_log[entity_type]"

      assert_select "input[name=?]", "audit_log[entity_id]"

      assert_select "input[name=?]", "audit_log[action]"

      assert_select "input[name=?]", "audit_log[metadata]"
    end
  end
end
