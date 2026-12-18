
class RolesController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin!
  before_action :set_role, only: [:show, :edit, :update, :destroy]
  before_action :set_permissions, only: [:new, :show, :edit]

  def index
    @roles = Role.order(:code)
  end

  def show
  end

  def new
    @role = Role.new
  end

  def create
    @role = Role.new(role_params)

    if @role.save
      redirect_to roles_path, notice: "Rol creado exitosamente."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @role.update(role_params)
      redirect_to roles_path, notice: "Rol actualizado exitosamente."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @role.destroy
      redirect_to roles_path, notice: "Rol eliminado exitosamente."
    else
      redirect_to roles_path, alert: "No se puede eliminar este rol porque está asignado a uno o más usuarios."
    end
  end

  private

  def set_role
    @role = Role.find(params[:id])
  end

  def set_permissions
    @permissions = Permission.order(:name)
  end

  def role_params
    params.require(:role).permit(:code, :description, permission_ids: [])
  end

  def require_admin!
    return if current_user&.admin?

    redirect_to points_path, alert: "No tienes permisos para acceder a esta sección."
  end
end
