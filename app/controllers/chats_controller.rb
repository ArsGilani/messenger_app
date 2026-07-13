# app/controllers/chats_controller.rb
class ChatsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_chat, only: [:show, :edit, :update, :destroy, :add_participant, :remove_participant]
  before_action :authorize_user!, only: [:edit, :update, :destroy, :add_participant, :remove_participant]

  def index
    @chats = current_user.chats
  end

  def show
    @messages = @chat.messages.order(created_at: :asc)
    @message = Message.new
  end

  def new
    @chat = Chat.new
    @users = User.where.not(id: current_user.id)
  end

  def create
    @chat = Chat.new(chat_params)
    @chat.user = current_user
    
    if @chat.save
      @chat.add_participant(current_user)
      
      if params[:chat][:user_ids]
        params[:chat][:user_ids].each do |user_id|
          @chat.add_participant(User.find(user_id))
        end
      end
      
      redirect_to @chat, notice: 'Чат создан'
    else
      @users = User.where.not(id: current_user.id)
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @users = User.where.not(id: current_user.id)
  end

  def update
    if @chat.update(chat_params)
      redirect_to @chat, notice: 'Чат обновлен'
    else
      @users = User.where.not(id: current_user.id)
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @chat.destroy
    redirect_to chats_path, notice: 'Чат удален'
  end

  def add_participant
    user = User.find(params[:user_id])
    @chat.add_participant(user)
    redirect_to @chat, notice: 'Участник добавлен'
  end

  def remove_participant
    user = User.find(params[:user_id])
    @chat.remove_participant(user)
    redirect_to @chat, notice: 'Участник удален'
  end

  private

  def set_chat
    @chat = Chat.find(params[:id])
  end

  def authorize_user!
    redirect_to chats_path, alert: 'Нет прав!' unless @chat.user == current_user
  end

  def chat_params
    params.require(:chat).permit(:name)
  end
end