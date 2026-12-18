class HomeController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin!

  def index
  end

  private

  def require_admin!
    return if current_user&.admin?

    redirect_to points_path, alert: "El panel principal está disponible solo para administradores."
  end
end
