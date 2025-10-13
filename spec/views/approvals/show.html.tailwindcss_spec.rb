require 'rails_helper'

RSpec.describe "approvals/show", type: :view do
  before(:each) do
    assign(:approval, Approval.create!(
      time_off_request: nil,
      actor: nil,
      action: "Action",
      comment: "MyText"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(//)
    expect(rendered).to match(/Action/)
    expect(rendered).to match(/MyText/)
  end
end
