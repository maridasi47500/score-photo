class WelcomeController < ApplicationController
  def index
    #@post=Post.all.where(user_id: current_user.try(:id))
    @posts=Post.all
  end
end
