require "rails_helper"

RSpec.describe TimeOffPoliciesController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/time_off_policies").to route_to("time_off_policies#index")
    end

    it "routes to #new" do
      expect(get: "/time_off_policies/new").to route_to("time_off_policies#new")
    end

    it "routes to #show" do
      expect(get: "/time_off_policies/1").to route_to("time_off_policies#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/time_off_policies/1/edit").to route_to("time_off_policies#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/time_off_policies").to route_to("time_off_policies#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/time_off_policies/1").to route_to("time_off_policies#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/time_off_policies/1").to route_to("time_off_policies#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/time_off_policies/1").to route_to("time_off_policies#destroy", id: "1")
    end
  end
end
