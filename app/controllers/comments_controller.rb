class CommentsController < ApplicationController
  def create
    comment = current_user.comments.build(comment_params)
    if comment.save
      redirect_to book_path(comment.book), success: t('defaults.flash_message.created', item: Comment.model_name.human)
    else
      redirect_to book_path(comment.book), danger: t('defaults.flash_message.not_created', item: Comment.model_name.human)
    end
  end

  def edit
    @comment = current_user.comments.find(params[:id])
    @book = @comment.book
  end

  def update
    @comment = current_user.comments.find(params[:id])
    @book = Book.find(params[:book_id])
    if @comment.update(comment_params)
      redirect_to book_path(@book), success: t('defaults.flash_message.updated', item: Comment.model_name.human)
    else
      flash.now[:danger] = t('defaults.flash_message.not_updated', item: @comment.model_name.human)
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @comment = current_user.comments.find(params[:id])
    @comment.destroy!
    @book = Book.find(params[:book_id])
    redirect_to book_path(@book), success: t('defaults.flash_message.deleted', item: Comment.model_name.human), status: :see_other
  end

  def comment_params
    params.require(:comment).permit(:body).merge(book_id: params[:book_id])
  end
end
