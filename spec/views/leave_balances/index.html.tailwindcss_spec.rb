require 'rails_helper'

RSpec.describe "leave_balances/index", type: :view do
  before(:each) do
    assign(:leave_balances, [
      LeaveBalance.create!(
        user: nil,
        time_off_type: nil,
        opening_balance: "9.99",
        accrued: "9.99",
        used: "9.99",
        remaining: "9.99"
      ),
      LeaveBalance.create!(
        user: nil,
        time_off_type: nil,
        opening_balance: "9.99",
        accrued: "9.99",
        used: "9.99",
        remaining: "9.99"
      )
    ])
  end

  it "renders a list of leave_balances" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("9.99".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("9.99".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("9.99".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("9.99".to_s), count: 2
  end
end
