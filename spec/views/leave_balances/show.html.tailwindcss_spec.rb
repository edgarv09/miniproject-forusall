require 'rails_helper'

RSpec.describe "leave_balances/show", type: :view do
  before(:each) do
    assign(:leave_balance, LeaveBalance.create!(
      user: nil,
      time_off_type: nil,
      opening_balance: "9.99",
      accrued: "9.99",
      used: "9.99",
      remaining: "9.99"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(//)
    expect(rendered).to match(/9.99/)
    expect(rendered).to match(/9.99/)
    expect(rendered).to match(/9.99/)
    expect(rendered).to match(/9.99/)
  end
end
