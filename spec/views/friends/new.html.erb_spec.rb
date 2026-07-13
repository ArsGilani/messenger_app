require 'rails_helper'

RSpec.describe "friends/new", type: :view do
  before(:each) do
    assign(:friend, Friend.new(
      user: nil,
      friend: nil,
      status: 1
    ))
  end

  it "renders new friend form" do
    render

    assert_select "form[action=?][method=?]", friends_path, "post" do

      assert_select "input[name=?]", "friend[user_id]"

      assert_select "input[name=?]", "friend[friend_id]"

      assert_select "input[name=?]", "friend[status]"
    end
  end
end
