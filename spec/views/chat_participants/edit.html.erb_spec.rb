require 'rails_helper'

RSpec.describe "chat_participants/edit", type: :view do
  before(:each) do
    @chat_participant = assign(:chat_participant, ChatParticipant.create!(
      chat: nil,
      user: nil
    ))
  end

  it "renders the edit chat_participant form" do
    render

    assert_select "form[action=?][method=?]", chat_participant_path(@chat_participant), "post" do

      assert_select "input[name=?]", "chat_participant[chat_id]"

      assert_select "input[name=?]", "chat_participant[user_id]"
    end
  end
end
