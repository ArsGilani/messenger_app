require 'rails_helper'

RSpec.describe "chat_participants/show", type: :view do
  before(:each) do
    @chat_participant = assign(:chat_participant, ChatParticipant.create!(
      chat: nil,
      user: nil
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(//)
  end
end
