require 'rails_helper'

RSpec.describe "chat_participants/index", type: :view do
  before(:each) do
    assign(:chat_participants, [
      ChatParticipant.create!(
        chat: nil,
        user: nil
      ),
      ChatParticipant.create!(
        chat: nil,
        user: nil
      )
    ])
  end

  it "renders a list of chat_participants" do
    render
    assert_select "tr>td", text: nil.to_s, count: 2
    assert_select "tr>td", text: nil.to_s, count: 2
  end
end
