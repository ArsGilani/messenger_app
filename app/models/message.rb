# app/models/message.rb
# app/models/message.rb
class Message < ApplicationRecord
  belongs_to :sender, class_name: 'User'
  belongs_to :receiver, class_name: 'User'
  
  validates :content, presence: true, length: { maximum: 1000 }
  
  scope :unread, -> { where(read: false) }
  scope :between, ->(user1, user2) {
    where("(sender_id = ? AND receiver_id = ?) OR (sender_id = ? AND receiver_id = ?)",
          user1.id, user2.id, user2.id, user1.id)
  }
  
  default_scope { order(created_at: :asc) }
end