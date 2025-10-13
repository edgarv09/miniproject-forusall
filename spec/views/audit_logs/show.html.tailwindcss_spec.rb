require 'rails_helper'

RSpec.describe "audit_logs/show", type: :view do
  before(:each) do
    assign(:audit_log, AuditLog.create!(
      actor: nil,
      entity_type: "Entity Type",
      entity_id: "",
      action: "Action",
      metadata: ""
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(/Entity Type/)
    expect(rendered).to match(//)
    expect(rendered).to match(/Action/)
    expect(rendered).to match(//)
  end
end
