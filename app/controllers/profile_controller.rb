class ProfileController < ApplicationController
  before_action :authenticate_user!
  before_action :set_profile, only: %i[show edit update]

  def show
    render "admin/profiles/show"
  end

  def edit
  end

  def update
    @profile.assign_attributes(profile_params)
    @user.assign_attributes(user_params)

    if @user.will_save_change_to_email? &&
       !@user.valid_password?(params[:current_password].to_s)

      @user.errors.add(:base, "Введите правильный текущий пароль")
      return render :edit, status: :unprocessable_content
    end

    ActiveRecord::Base.transaction do
      @profile.save!
      @user.save!
    end

    redirect_to profile_path,
                notice: "Профиль успешно обновлён.",
                status: :see_other

  rescue ActiveRecord::RecordInvalid
    render :edit, status: :unprocessable_content
  end

  private

  def set_profile
    @user = current_user
    @profile = current_user.profile
  end

  def profile_params
    params.expect(profile: [:username])
  end

  def user_params
    params.expect(user: [:phone, :email])
  end
end