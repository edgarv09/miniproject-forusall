require 'rails_helper'

RSpec.describe "holidays/show", type: :view do
  before(:each) do
    assign(:holiday, Holiday.create!(
      name: "Name",
      country_code: "Country Code",
      region: "Region"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Name/)
    expect(rendered).to match(/Country Code/)
    expect(rendered).to match(/Region/)
  end
end
