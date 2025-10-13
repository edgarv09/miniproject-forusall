require 'rails_helper'

RSpec.describe "webhook_endpoints/show", type: :view do
  before(:each) do
    assign(:webhook_endpoint, WebhookEndpoint.create!(
      name: "Name",
      url: "Url",
      secret: "Secret",
      active: false
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Name/)
    expect(rendered).to match(/Url/)
    expect(rendered).to match(/Secret/)
    expect(rendered).to match(/false/)
  end
end
