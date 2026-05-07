class BooksController < ApplicationController
  def new
    @book = Book.new
  end

  def index
    @books = Book.all
  end

  def create
    @book = Book.new(book_params)
    if @book.save
      redirect_to books_path, success: t('books.create.success')
    else
      flash.now[:danger] = t('books.create.failure')
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @book = Book.find(params[:id])
    @comments = @book.comments.includes(:user).order(created_at: :desc)
    @comment  = Comment.new
  end

  def book_params
    params.require(:book).permit(:title, :author)
  end
end
