require 'rails_helper'

RSpec.describe "time_off_requests/index", type: :view do
  before(:each) do
    assign(:time_off_requests, [
      TimeOffRequest.create!(
        user: nil,
        time_off_type: nil,
        status: "Status",
        days: "9.99",
        reason: "MyText",
        manager: nil,
        decision_comment: "MyText",
        policy_snapshot: ""
      ),
      TimeOffRequest.create!(
        user: nil,
        time_off_type: nil,
        status: "Status",
        days: "9.99",
        reason: "MyText",
        manager: nil,
        decision_comment: "MyText",
        policy_snapshot: ""
      )
    ])
  end

  it "renders a list of time_off_requests" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Status".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("9.99".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("".to_s), count: 2
  end
end
