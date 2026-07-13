# app/models/friend.rb
class Friend < ApplicationRecord
  belongs_to :user
  belongs_to :friend, class_name: 'User'
  
  validates :user_id, uniqueness: { scope: :friend_id }
  validate :not_self_friendship
  
  enum status: { pending: 0, accepted: 1, blocked: 2 }
  
  private
  
  def not_self_friendship
    errors.add(:friend_id, "нельзя добавить себя") if user_id == friend_id
  end
end