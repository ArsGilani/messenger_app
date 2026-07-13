require 'rails_helper'

RSpec.describe "friends/edit", type: :view do
  before(:each) do
    @friend = assign(:friend, Friend.create!(
      user: nil,
      friend: nil,
      status: 1
    ))
  end

  it "renders the edit friend form" do
    render

    assert_select "form[action=?][method=?]", friend_path(@friend), "post" do

      assert_select "input[name=?]", "friend[user_id]"

      assert_select "input[name=?]", "friend[friend_id]"

      assert_select "input[name=?]", "friend[status]"
    end
  end
end
