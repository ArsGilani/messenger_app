# app/controllers/messages_controller.rb
class MessagesController < ApplicationController
  before_action :authenticate_user!

  def index
    @conversations = current_user.conversations
    @unread_count = current_user.unread_messages_count
    
    if params[:user_id]
      @user = User.find(params[:user_id])
      @messages = Message.between(current_user, @user)
                        .order(created_at: :asc)
                        .page(params[:page])
                        .per(50)
      current_user.mark_messages_as_read(@user)
    end
  end

  def show
    @other_user = User.find(params[:id])
    @messages = Message.between(current_user, @other_user)
                      .order(created_at: :asc)
                      .page(params[:page])
                      .per(50)
    current_user.mark_messages_as_read(@other_user)
    @message = Message.new
  end

  def create
    @receiver = User.find(params[:receiver_id])
    @message = current_user.sent_messages.build(message_params)
    @message.receiver = @receiver
    
    if @message.save
      redirect_to messages_path(user_id: @receiver.id), notice: 'Сообщение отправлено'
    else
      redirect_to messages_path, alert: 'Ошибка'
    end
  end

  private

  def message_params
    params.require(:message).permit(:content)
  end
end