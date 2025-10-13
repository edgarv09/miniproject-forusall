require "rails_helper"

RSpec.describe WebhookEndpointsController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/webhook_endpoints").to route_to("webhook_endpoints#index")
    end

    it "routes to #new" do
      expect(get: "/webhook_endpoints/new").to route_to("webhook_endpoints#new")
    end

    it "routes to #show" do
      expect(get: "/webhook_endpoints/1").to route_to("webhook_endpoints#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/webhook_endpoints/1/edit").to route_to("webhook_endpoints#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/webhook_endpoints").to route_to("webhook_endpoints#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/webhook_endpoints/1").to route_to("webhook_endpoints#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/webhook_endpoints/1").to route_to("webhook_endpoints#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/webhook_endpoints/1").to route_to("webhook_endpoints#destroy", id: "1")
    end
  end
end
