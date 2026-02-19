class LikesController < ApplicationController

  def create
    like = Like.new
    like.post_id = params[:post_id]
    like.user_name = params[:user_name]

    already_liked = Like.where(post_id: params[:post_id], user_name: params[:user_name]).exists?
    like.save unless already_liked

    redirect_to "/posts?user_name=#{params[:user_name]}"
  end

end