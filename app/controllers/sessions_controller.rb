class SessionsController < ApplicationController
  def new
  end
 # Este método maneja la creación de una nueva sesión (inicio de sesión) para un usuario. 
 #Se busca al usuario por su correo electrónico y se autentica la contraseña proporcionada. Si la autenticación es exitosa, se establece la sesión del usuario y se redirige a la página principal con un mensaje de éxito.
 #Si falla, se muestra un mensaje de error y se vuelve a renderizar el formulario de inicio de sesión.
 def create
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to(user.admin? ? root_path : points_path, notice: "Inicio de sesión exitoso.")
    else
      flash.now[:alert] = "Correo electrónico o contraseña inválidos."
      render :new, status: :unprocessable_entity
    end
  end
# Este método maneja la destrucción de la sesión del usuario (cierre de sesión).
#Se restablece la sesión del usuario y se redirige a la página de inicio de sesión con un mensaje de éxito.
  def destroy
    reset_session
    redirect_to login_path, notice: "Sesión cerrada exitosamente."
  end
end
