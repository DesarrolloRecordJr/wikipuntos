class ApplicationController < ActionController::Base

  # Este método se ejecuta antes de cada acción en los controladores que heredan de ApplicationController.
  # Se utiliza para verificar si un usuario ha iniciado sesión antes de permitir el acceso a ciertas acciones.
  #Si el usuario no ha iniciado sesión, se redirige a la página de inicio de sesión con un mensaje de alerta.
  helper_method :current_user

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def authenticate_user!
    unless current_user
      redirect_to login_path, alert: "Debes iniciar sesión para acceder a esta sección."
    end
  end
end