require 'rails_helper'

RSpec.describe "time_off_types/edit", type: :view do
  let(:time_off_type) {
    TimeOffType.create!(
      key: "MyString",
      name: "MyString",
      paid: false,
      requires_approval: false
    )
  }

  before(:each) do
    assign(:time_off_type, time_off_type)
  end

  it "renders the edit time_off_type form" do
    render

    assert_select "form[action=?][method=?]", time_off_type_path(time_off_type), "post" do

      assert_select "input[name=?]", "time_off_type[key]"

      assert_select "input[name=?]", "time_off_type[name]"

      assert_select "input[name=?]", "time_off_type[paid]"

      assert_select "input[name=?]", "time_off_type[requires_approval]"
    end
  end
end
