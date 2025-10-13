require 'rails_helper'

RSpec.describe "webhook_endpoints/index", type: :view do
  before(:each) do
    assign(:webhook_endpoints, [
      WebhookEndpoint.create!(
        name: "Name",
        url: "Url",
        secret: "Secret",
        active: false
      ),
      WebhookEndpoint.create!(
        name: "Name",
        url: "Url",
        secret: "Secret",
        active: false
      )
    ])
  end

  it "renders a list of webhook_endpoints" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Url".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Secret".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(false.to_s), count: 2
  end
end
