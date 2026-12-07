class FavoritesController < ApplicationController
  before_action :authenticate_user!

  def create
    internship = Internship.find(params[:internship_id])

    current_user.favorites.find_or_create_by!(
      internship: internship
    )

    redirect_back fallback_location: internships_path,
                  notice: "Стажировка добавлена в избранное",
                  status: :see_other
  end

  def destroy
    favorite = current_user.favorites.find(params.expect(:id))
    favorite.destroy!

    redirect_back fallback_location: internships_path,
                  notice: "Стажировка удалена из избранного",
                  status: :see_other
  end
end