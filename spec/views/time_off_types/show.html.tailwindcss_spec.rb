require 'rails_helper'

RSpec.describe "time_off_types/show", type: :view do
  before(:each) do
    assign(:time_off_type, TimeOffType.create!(
      key: "Key",
      name: "Name",
      paid: false,
      requires_approval: false
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Key/)
    expect(rendered).to match(/Name/)
    expect(rendered).to match(/false/)
    expect(rendered).to match(/false/)
  end
end
