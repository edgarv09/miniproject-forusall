require "rails_helper"

RSpec.describe TimeOffTypesController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/time_off_types").to route_to("time_off_types#index")
    end

    it "routes to #new" do
      expect(get: "/time_off_types/new").to route_to("time_off_types#new")
    end

    it "routes to #show" do
      expect(get: "/time_off_types/1").to route_to("time_off_types#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/time_off_types/1/edit").to route_to("time_off_types#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/time_off_types").to route_to("time_off_types#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/time_off_types/1").to route_to("time_off_types#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/time_off_types/1").to route_to("time_off_types#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/time_off_types/1").to route_to("time_off_types#destroy", id: "1")
    end
  end
end
