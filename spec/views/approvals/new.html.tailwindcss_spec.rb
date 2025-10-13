require 'rails_helper'

RSpec.describe "approvals/new", type: :view do
  before(:each) do
    assign(:approval, Approval.new(
      time_off_request: nil,
      actor: nil,
      action: "MyString",
      comment: "MyText"
    ))
  end

  it "renders new approval form" do
    render

    assert_select "form[action=?][method=?]", approvals_path, "post" do

      assert_select "input[name=?]", "approval[time_off_request_id]"

      assert_select "input[name=?]", "approval[actor_id]"

      assert_select "input[name=?]", "approval[action]"

      assert_select "textarea[name=?]", "approval[comment]"
    end
  end
end
