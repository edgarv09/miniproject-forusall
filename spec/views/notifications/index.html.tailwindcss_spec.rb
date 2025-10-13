require 'rails_helper'

RSpec.describe "notifications/index", type: :view do
  before(:each) do
    assign(:notifications, [
      Notification.create!(
        user: nil,
        time_off_request: nil,
        webhook_endpoint: nil,
        channel: "Channel",
        event_type: "Event Type",
        payload: "",
        status: "Status",
        attempts: 2,
        last_error: "MyText"
      ),
      Notification.create!(
        user: nil,
        time_off_request: nil,
        webhook_endpoint: nil,
        channel: "Channel",
        event_type: "Event Type",
        payload: "",
        status: "Status",
        attempts: 2,
        last_error: "MyText"
      )
    ])
  end

  it "renders a list of notifications" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Channel".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Event Type".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Status".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(2.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
  end
end
