class HomeController < ApplicationController

  def index
  end

  def set_name
    redirect_to "/posts?user_name=#{params[:user_name]}"
  end

end