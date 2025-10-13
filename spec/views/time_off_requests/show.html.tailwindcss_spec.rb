require 'rails_helper'

RSpec.describe "time_off_requests/show", type: :view do
  before(:each) do
    assign(:time_off_request, TimeOffRequest.create!(
      user: nil,
      time_off_type: nil,
      status: "Status",
      days: "9.99",
      reason: "MyText",
      manager: nil,
      decision_comment: "MyText",
      policy_snapshot: ""
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(//)
    expect(rendered).to match(/Status/)
    expect(rendered).to match(/9.99/)
    expect(rendered).to match(/MyText/)
    expect(rendered).to match(//)
    expect(rendered).to match(/MyText/)
    expect(rendered).to match(//)
  end
end
