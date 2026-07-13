require "rails_helper"

RSpec.describe ChatParticipantsController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/chat_participants").to route_to("chat_participants#index")
    end

    it "routes to #new" do
      expect(get: "/chat_participants/new").to route_to("chat_participants#new")
    end

    it "routes to #show" do
      expect(get: "/chat_participants/1").to route_to("chat_participants#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/chat_participants/1/edit").to route_to("chat_participants#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/chat_participants").to route_to("chat_participants#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/chat_participants/1").to route_to("chat_participants#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/chat_participants/1").to route_to("chat_participants#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/chat_participants/1").to route_to("chat_participants#destroy", id: "1")
    end
  end
end
