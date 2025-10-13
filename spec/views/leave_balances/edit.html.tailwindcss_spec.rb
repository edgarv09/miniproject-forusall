require 'rails_helper'

RSpec.describe "leave_balances/edit", type: :view do
  let(:leave_balance) {
    LeaveBalance.create!(
      user: nil,
      time_off_type: nil,
      opening_balance: "9.99",
      accrued: "9.99",
      used: "9.99",
      remaining: "9.99"
    )
  }

  before(:each) do
    assign(:leave_balance, leave_balance)
  end

  it "renders the edit leave_balance form" do
    render

    assert_select "form[action=?][method=?]", leave_balance_path(leave_balance), "post" do

      assert_select "input[name=?]", "leave_balance[user_id]"

      assert_select "input[name=?]", "leave_balance[time_off_type_id]"

      assert_select "input[name=?]", "leave_balance[opening_balance]"

      assert_select "input[name=?]", "leave_balance[accrued]"

      assert_select "input[name=?]", "leave_balance[used]"

      assert_select "input[name=?]", "leave_balance[remaining]"
    end
  end
end
