require 'rails_helper'

RSpec.describe "time_off_requests/edit", type: :view do
  let(:time_off_request) {
    TimeOffRequest.create!(
      user: nil,
      time_off_type: nil,
      status: "MyString",
      days: "9.99",
      reason: "MyText",
      manager: nil,
      decision_comment: "MyText",
      policy_snapshot: ""
    )
  }

  before(:each) do
    assign(:time_off_request, time_off_request)
  end

  it "renders the edit time_off_request form" do
    render

    assert_select "form[action=?][method=?]", time_off_request_path(time_off_request), "post" do

      assert_select "input[name=?]", "time_off_request[user_id]"

      assert_select "input[name=?]", "time_off_request[time_off_type_id]"

      assert_select "input[name=?]", "time_off_request[status]"

      assert_select "input[name=?]", "time_off_request[days]"

      assert_select "textarea[name=?]", "time_off_request[reason]"

      assert_select "input[name=?]", "time_off_request[manager_id]"

      assert_select "textarea[name=?]", "time_off_request[decision_comment]"

      assert_select "input[name=?]", "time_off_request[policy_snapshot]"
    end
  end
end
