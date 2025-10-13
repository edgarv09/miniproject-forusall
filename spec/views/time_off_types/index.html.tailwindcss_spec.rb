require 'rails_helper'

RSpec.describe "time_off_types/index", type: :view do
  before(:each) do
    assign(:time_off_types, [
      TimeOffType.create!(
        key: "Key",
        name: "Name",
        paid: false,
        requires_approval: false
      ),
      TimeOffType.create!(
        key: "Key",
        name: "Name",
        paid: false,
        requires_approval: false
      )
    ])
  end

  it "renders a list of time_off_types" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Key".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(false.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(false.to_s), count: 2
  end
end
