class BooksController < ApplicationController
  def new
    @book = Book.new
  end

  def index
    #@books = Book.preload(:favorites)
    @books = Book.all.order(title: :asc)
    @my_interest_book_ids = current_user.interest_books.pluck(:book_id)
    @my_favorite_book_ids = current_user.favorite_books.pluck(:book_id)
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
    @my_interest_book_ids = current_user.interests.pluck(:book_id)
    @my_favorite_book_ids = current_user.favorites.pluck(:book_id)
  end

  def book_params
    params.require(:book).permit(:title, :author)
  end
end
