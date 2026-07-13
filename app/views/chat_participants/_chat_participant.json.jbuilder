json.extract! chat_participant, :id, :chat_id, :user_id, :created_at, :updated_at
json.url chat_participant_url(chat_participant, format: :json)
