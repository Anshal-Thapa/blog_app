class CommentsController < ApplicationController
  def create
    Rails.logger.debug "PARAMS: #{params.inspect}"
    @post = Post.find(params[:post_id])
    @comment = @post.comments.new(comment_params)
    if @comment.save
      redirect_to @post, notice: "Comment was successfully created."
    else
      redirect_to @post, alert: "Failed to create comment: " + @comment.errors.full_messages.to_sentence
    end
  end

  def destroy
    @post = Post.find(params[:post_id])
    @comment = @post.comments.find(params[:id])
    @comment.destroy
    redirect_to @post, notice: "Comment was successfully destroyed."
  end

  private

  def comment_params
    params.expect(comment: [:author, :body])
  end
end
