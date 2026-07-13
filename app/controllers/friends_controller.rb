# app/controllers/friends_controller.rb
class FriendsController < ApplicationController
  before_action :authenticate_user!

  def index
    @friends = current_user.friends.page(params[:page]).per(20)
    @pending_requests = current_user.pending_friend_requests.includes(:user)
  end

  def create
    user = User.find(params[:user_id])
    current_user.add_friend(user)
    redirect_to friends_path, notice: 'Запрос в друзья отправлен'
  end

  def accept
    friendship = Friend.find(params[:id])
    if friendship.friend == current_user && friendship.pending?
      friendship.update(status: 1)
      redirect_to friends_path, notice: 'Запрос принят'
    else
      redirect_to friends_path, alert: 'Ошибка'
    end
  end

  def reject
    friendship = Friend.find(params[:id])
    if friendship.friend == current_user && friendship.pending?
      friendship.destroy
      redirect_to friends_path, notice: 'Запрос отклонен'
    else
      redirect_to friends_path, alert: 'Ошибка'
    end
  end

  def destroy
    friend = User.find(params[:id])
    current_user.remove_friend(friend)
    redirect_to friends_path, notice: 'Друг удален'
  end
end