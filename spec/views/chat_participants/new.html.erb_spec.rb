require 'rails_helper'

RSpec.describe "chat_participants/new", type: :view do
  before(:each) do
    assign(:chat_participant, ChatParticipant.new(
      chat: nil,
      user: nil
    ))
  end

  it "renders new chat_participant form" do
    render

    assert_select "form[action=?][method=?]", chat_participants_path, "post" do

      assert_select "input[name=?]", "chat_participant[chat_id]"

      assert_select "input[name=?]", "chat_participant[user_id]"
    end
  end
end
