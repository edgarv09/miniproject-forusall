require 'rails_helper'

RSpec.describe "webhook_endpoints/new", type: :view do
  before(:each) do
    assign(:webhook_endpoint, WebhookEndpoint.new(
      name: "MyString",
      url: "MyString",
      secret: "MyString",
      active: false
    ))
  end

  it "renders new webhook_endpoint form" do
    render

    assert_select "form[action=?][method=?]", webhook_endpoints_path, "post" do

      assert_select "input[name=?]", "webhook_endpoint[name]"

      assert_select "input[name=?]", "webhook_endpoint[url]"

      assert_select "input[name=?]", "webhook_endpoint[secret]"

      assert_select "input[name=?]", "webhook_endpoint[active]"
    end
  end
end
