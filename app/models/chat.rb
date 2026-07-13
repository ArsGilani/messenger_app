# app/models/chat.rb
class Chat < ApplicationRecord
  belongs_to :user  # создатель чата
  has_many :chat_participants, dependent: :destroy
  has_many :users, through: :chat_participants
  has_many :messages, dependent: :destroy
  
  validates :name, presence: true, if: -> { users.count > 2 }
  
  def add_participant(user)
    chat_participants.find_or_create_by(user: user)
  end
  
  def remove_participant(user)
    chat_participants.find_by(user: user)&.destroy
  end
  
  def is_participant?(user)
    users.include?(user)
  end
end