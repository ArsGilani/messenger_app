# app/models/post.rb
class Post < ApplicationRecord
  belongs_to :user
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy
  
  validates :content, presence: true, length: { maximum: 1000 }
  
  default_scope { order(created_at: :desc) }
  
  def liked_by?(user)
    likes.exists?(user: user)
  end
  
  def toggle_like(user)
    if liked_by?(user)
      likes.find_by(user: user)&.destroy
      false
    else
      likes.create(user: user)
      true
    end
  end
end