require 'rails_helper'

RSpec.describe "approvals/edit", type: :view do
  let(:approval) {
    Approval.create!(
      time_off_request: nil,
      actor: nil,
      action: "MyString",
      comment: "MyText"
    )
  }

  before(:each) do
    assign(:approval, approval)
  end

  it "renders the edit approval form" do
    render

    assert_select "form[action=?][method=?]", approval_path(approval), "post" do

      assert_select "input[name=?]", "approval[time_off_request_id]"

      assert_select "input[name=?]", "approval[actor_id]"

      assert_select "input[name=?]", "approval[action]"

      assert_select "textarea[name=?]", "approval[comment]"
    end
  end
end
