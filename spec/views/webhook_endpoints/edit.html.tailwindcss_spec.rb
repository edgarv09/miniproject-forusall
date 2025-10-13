require 'rails_helper'

RSpec.describe "webhook_endpoints/edit", type: :view do
  let(:webhook_endpoint) {
    WebhookEndpoint.create!(
      name: "MyString",
      url: "MyString",
      secret: "MyString",
      active: false
    )
  }

  before(:each) do
    assign(:webhook_endpoint, webhook_endpoint)
  end

  it "renders the edit webhook_endpoint form" do
    render

    assert_select "form[action=?][method=?]", webhook_endpoint_path(webhook_endpoint), "post" do

      assert_select "input[name=?]", "webhook_endpoint[name]"

      assert_select "input[name=?]", "webhook_endpoint[url]"

      assert_select "input[name=?]", "webhook_endpoint[secret]"

      assert_select "input[name=?]", "webhook_endpoint[active]"
    end
  end
end
