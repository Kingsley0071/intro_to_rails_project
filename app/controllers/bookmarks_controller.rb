class BookmarksController < ApplicationController
  def create
    Bookmark.create!(user_id: current_user.id, city_id: params[:city_id])
    redirect_to cities_path
  end

  def destroy
    Bookmark.find(params[:id]).destroy
    redirect_to cities_path
  end
end
