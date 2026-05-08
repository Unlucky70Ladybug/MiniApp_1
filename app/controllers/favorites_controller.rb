class FavoritesController < ApplicationController
  def index
    @favorite_books = User.find(params[:user_id]).favorite_books
  end

  def create
    @favorite = current_user.favorites.build(book_id: params[:book_id])
    if @favorite.save
      redirect_to request.referer, success: t('favorites.create.success')
    else
      @books = Book.preload(:favorites)
      @my_favorite_book_ids = current_user.favorite_books.pluck(:book_id)
      redirect_to request.referer, success: t('favorites.create.failure')
    end
  end

  def destroy
    favorite = current_user.favorites.find_by(book_id: params[:id])
    favorite.destroy!
    redirect_to request.referer, status: :see_other, success: t('favorites.destroy.success')
  end

  def favorites
    @favorite_books =  current_user.favorite_books.preload(:favorites)
    @my_favorite_book_ids = @favorite_books.pluck(:book_id)
    render 'index'
  end
end
