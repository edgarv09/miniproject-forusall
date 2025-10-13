require 'rails_helper'

RSpec.describe "time_off_policies/show", type: :view do
  before(:each) do
    assign(:time_off_policy, TimeOffPolicy.create!(
      time_off_type: nil,
      department: nil,
      yearly_allowance_days: "9.99",
      accrual_period: "Accrual Period",
      accrual_rate_per_period: "9.99",
      allow_negative_balance: false
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(//)
    expect(rendered).to match(/9.99/)
    expect(rendered).to match(/Accrual Period/)
    expect(rendered).to match(/9.99/)
    expect(rendered).to match(/false/)
  end
end
