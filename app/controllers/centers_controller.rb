class CentersController < ApplicationController
  before_action :authenticate_user!
  # Establecemos el centro de costo seleccionado antes de las acciones show, edit, update y destroy.
  before_action :set_center, only: [:show, :edit, :update, :destroy]

  # Trae todos los centros de costo junto con sus zonas asociadas, ordenados por nombre ascendente.
  def index
    @centers = Center.includes(:zone).order(name: :asc)
  end

  def show
  end
  #Creamos un nuevo centro de costo y lo asociamos a una zona existente.
  def new
    @center = Center.new
  end
  def create
    @center = Center.new(center_params)

    if @center.save
      redirect_to centers_path, notice: "Centro de costo creado exitosamente."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end
  # Actualizamos los atributos del centro de costo seleccionado.
  def update
    if @center.update(center_params)
      redirect_to centers_path, notice: "Centro de costo actualizado exitosamente."
    else
      render :edit, status: :unprocessable_entity
    end
  end
  # Eliminamos el centro de costo seleccionado.
  def destroy
    if @center.destroy
      redirect_to centers_path, notice: "Centro de costo eliminado exitosamente."
    end
  end

  private
  # Establecemos el centro de costo seleccionado antes de las acciones show, edit, update y destroy.
  def set_center
    @center = Center.find(params[:id])
  end
  # Permitimos solo los parámetros necesarios para crear o actualizar un centro de costo.
  def center_params
    params.require(:center).permit(:name, :zone_id)
  end
end