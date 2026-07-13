# app/models/user.rb
class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :trackable

  validates :name, presence: true, 
                   length: { minimum: 2, maximum: 50 },
                   uniqueness: { case_sensitive: false }
  validates :bio, length: { maximum: 500 }, allow_blank: true

  # Ассоциации
  has_many :posts, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy

  # Друзья
  has_many :friendships, dependent: :destroy
  has_many :friends, -> { where(friends: { status: 1 }) }, 
           through: :friendships, source: :friend

  has_many :pending_friend_requests, -> { where(status: 0) }, 
           class_name: 'Friend', foreign_key: :friend_id
  has_many :pending_friends, through: :pending_friend_requests, source: :user

  # Сообщения
  has_many :sent_messages, class_name: 'Message', foreign_key: :sender_id
  has_many :received_messages, class_name: 'Message', foreign_key: :receiver_id

  # Чаты
  has_many :chat_participants, dependent: :destroy
  has_many :chats, through: :chat_participants

  scope :online, -> { where(online: true) }
  scope :recent, -> { order(created_at: :desc) }

  def friends_with?(user)
    friends.include?(user)
  end

  def add_friend(user)
    return false if user == self || friends_with?(user)
    friendships.create(friend: user, status: 0)
  end

  def accept_friend(user)
    friendship = Friend.find_by(user: user, friend: self, status: 0)
    friendship&.update(status: 1)
  end

  def reject_friend(user)
    Friend.find_by(user: user, friend: self, status: 0)&.destroy
  end

  def remove_friend(user)
    Friend.where(user: self, friend: user).or(
      Friend.where(user: user, friend: self)
    ).destroy_all
  end

  def unread_messages_count
    received_messages.where(read: false).count
  end

  def mark_messages_as_read(user)
    received_messages.where(sender: user).update_all(read: true)
  end

  def conversations
    User.joins("INNER JOIN messages ON (messages.sender_id = users.id OR messages.receiver_id = users.id)")
        .where("messages.sender_id = ? OR messages.receiver_id = ?", id, id)
        .where.not(id: id)
        .distinct
  end

  def online?
    online && last_seen_at > 5.minutes.ago
  end

  def update_online_status
    update(online: true, last_seen_at: Time.current)
  end

  def go_offline
    update(online: false)
  end
end