class InterestsController < ApplicationController
  def create
    @interest = current_user.interests.build(book_id: params[:book_id])
    if @interest.save
      redirect_to request.referer, success: t('interests.create.success')
    else
      redirect_to request.referer, success: t('interests.create.failure')
    end
  end

  def destroy
    interest = current_user.interests.find_by(book_id: params[:id])
    interest.destroy!
    redirect_to request.referer, status: :see_other, success: t('interests.destroy.success')
  end

  def interests
    #　あとで変数名を変更する
    @interest_books = current_user.interest_books
    @my_interest_book_ids = current_user.interest_books.pluck(:book_id)
    @my_favorite_book_ids = current_user.favorite_books.pluck(:book_id)
    render 'index'
  end

end
