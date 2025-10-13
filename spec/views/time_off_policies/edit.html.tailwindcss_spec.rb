require 'rails_helper'

RSpec.describe "time_off_policies/edit", type: :view do
  let(:time_off_policy) {
    TimeOffPolicy.create!(
      time_off_type: nil,
      department: nil,
      yearly_allowance_days: "9.99",
      accrual_period: "MyString",
      accrual_rate_per_period: "9.99",
      allow_negative_balance: false
    )
  }

  before(:each) do
    assign(:time_off_policy, time_off_policy)
  end

  it "renders the edit time_off_policy form" do
    render

    assert_select "form[action=?][method=?]", time_off_policy_path(time_off_policy), "post" do

      assert_select "input[name=?]", "time_off_policy[time_off_type_id]"

      assert_select "input[name=?]", "time_off_policy[department_id]"

      assert_select "input[name=?]", "time_off_policy[yearly_allowance_days]"

      assert_select "input[name=?]", "time_off_policy[accrual_period]"

      assert_select "input[name=?]", "time_off_policy[accrual_rate_per_period]"

      assert_select "input[name=?]", "time_off_policy[allow_negative_balance]"
    end
  end
end
