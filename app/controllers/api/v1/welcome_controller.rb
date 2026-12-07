class Api::V1::WelcomeController < ApplicationController
  def index
    @internships = Internship.includes(:company).order(created_at: :desc)
  end

  def about
  end
end
