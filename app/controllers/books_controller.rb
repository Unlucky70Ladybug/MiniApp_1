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
  end

end
