require 'rails_helper'

RSpec.describe "time_off_policies/index", type: :view do
  before(:each) do
    assign(:time_off_policies, [
      TimeOffPolicy.create!(
        time_off_type: nil,
        department: nil,
        yearly_allowance_days: "9.99",
        accrual_period: "Accrual Period",
        accrual_rate_per_period: "9.99",
        allow_negative_balance: false
      ),
      TimeOffPolicy.create!(
        time_off_type: nil,
        department: nil,
        yearly_allowance_days: "9.99",
        accrual_period: "Accrual Period",
        accrual_rate_per_period: "9.99",
        allow_negative_balance: false
      )
    ])
  end

  it "renders a list of time_off_policies" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("9.99".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Accrual Period".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("9.99".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(false.to_s), count: 2
  end
end
