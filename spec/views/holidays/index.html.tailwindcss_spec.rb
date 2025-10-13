require 'rails_helper'

RSpec.describe "holidays/index", type: :view do
  before(:each) do
    assign(:holidays, [
      Holiday.create!(
        name: "Name",
        country_code: "Country Code",
        region: "Region"
      ),
      Holiday.create!(
        name: "Name",
        country_code: "Country Code",
        region: "Region"
      )
    ])
  end

  it "renders a list of holidays" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Country Code".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Region".to_s), count: 2
  end
end
