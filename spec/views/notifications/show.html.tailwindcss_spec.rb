require 'rails_helper'

RSpec.describe "notifications/show", type: :view do
  before(:each) do
    assign(:notification, Notification.create!(
      user: nil,
      time_off_request: nil,
      webhook_endpoint: nil,
      channel: "Channel",
      event_type: "Event Type",
      payload: "",
      status: "Status",
      attempts: 2,
      last_error: "MyText"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(//)
    expect(rendered).to match(//)
    expect(rendered).to match(/Channel/)
    expect(rendered).to match(/Event Type/)
    expect(rendered).to match(//)
    expect(rendered).to match(/Status/)
    expect(rendered).to match(/2/)
    expect(rendered).to match(/MyText/)
  end
end
