require 'rails_helper'

RSpec.describe "approvals/index", type: :view do
  before(:each) do
    assign(:approvals, [
      Approval.create!(
        time_off_request: nil,
        actor: nil,
        action: "Action",
        comment: "MyText"
      ),
      Approval.create!(
        time_off_request: nil,
        actor: nil,
        action: "Action",
        comment: "MyText"
      )
    ])
  end

  it "renders a list of approvals" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Action".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
  end
end
