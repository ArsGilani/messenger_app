# app/models/comment.rb
class Comment < ApplicationRecord
  belongs_to :user
  belongs_to :post, counter_cache: true
  
  validates :content, presence: true, length: { maximum: 500 }
  
  default_scope { order(created_at: :asc) }
end