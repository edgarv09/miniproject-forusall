require 'rails_helper'

RSpec.describe "notifications/new", type: :view do
  before(:each) do
    assign(:notification, Notification.new(
      user: nil,
      time_off_request: nil,
      webhook_endpoint: nil,
      channel: "MyString",
      event_type: "MyString",
      payload: "",
      status: "MyString",
      attempts: 1,
      last_error: "MyText"
    ))
  end

  it "renders new notification form" do
    render

    assert_select "form[action=?][method=?]", notifications_path, "post" do

      assert_select "input[name=?]", "notification[user_id]"

      assert_select "input[name=?]", "notification[time_off_request_id]"

      assert_select "input[name=?]", "notification[webhook_endpoint_id]"

      assert_select "input[name=?]", "notification[channel]"

      assert_select "input[name=?]", "notification[event_type]"

      assert_select "input[name=?]", "notification[payload]"

      assert_select "input[name=?]", "notification[status]"

      assert_select "input[name=?]", "notification[attempts]"

      assert_select "textarea[name=?]", "notification[last_error]"
    end
  end
end
