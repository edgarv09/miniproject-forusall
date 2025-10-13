require 'rails_helper'

RSpec.describe "time_off_types/new", type: :view do
  before(:each) do
    assign(:time_off_type, TimeOffType.new(
      key: "MyString",
      name: "MyString",
      paid: false,
      requires_approval: false
    ))
  end

  it "renders new time_off_type form" do
    render

    assert_select "form[action=?][method=?]", time_off_types_path, "post" do

      assert_select "input[name=?]", "time_off_type[key]"

      assert_select "input[name=?]", "time_off_type[name]"

      assert_select "input[name=?]", "time_off_type[paid]"

      assert_select "input[name=?]", "time_off_type[requires_approval]"
    end
  end
end
