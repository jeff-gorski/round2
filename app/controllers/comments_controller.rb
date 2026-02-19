class CommentsController < ApplicationController

  def create
    comment = Comment.new
    comment.post_id = params[:post_id]
    comment.author = params[:user_name]
    comment.body = params[:body]
    comment.save

    redirect_to "/posts?user_name=#{params[:user_name]}"
  end

end