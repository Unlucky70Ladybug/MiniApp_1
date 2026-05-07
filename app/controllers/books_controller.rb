class BooksController < ApplicationController
  def new

  end

  def index
    @books = Book.all
  end

  def create

  end

  def show
    @book = Book.find(params[:id])
    @comments = @book.comments.includes(:user).order(created_at: :desc)
    @comment  = Comment.new
  end

end
