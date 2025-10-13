require 'rails_helper'

RSpec.describe "leave_balances/new", type: :view do
  before(:each) do
    assign(:leave_balance, LeaveBalance.new(
      user: nil,
      time_off_type: nil,
      opening_balance: "9.99",
      accrued: "9.99",
      used: "9.99",
      remaining: "9.99"
    ))
  end

  it "renders new leave_balance form" do
    render

    assert_select "form[action=?][method=?]", leave_balances_path, "post" do

      assert_select "input[name=?]", "leave_balance[user_id]"

      assert_select "input[name=?]", "leave_balance[time_off_type_id]"

      assert_select "input[name=?]", "leave_balance[opening_balance]"

      assert_select "input[name=?]", "leave_balance[accrued]"

      assert_select "input[name=?]", "leave_balance[used]"

      assert_select "input[name=?]", "leave_balance[remaining]"
    end
  end
end
