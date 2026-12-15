class TechnologiesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_technology, only: [:show, :edit, :update, :destroy]

  # Listamos las tecnologías ordenadas por nombre.
  def index
    @technologies = Technology.order(name: :asc)
  end

  def show
  end

  # Preparamos una nueva tecnología.
  def new
    @technology = Technology.new
  end

  # Creamos una tecnología.
  def create
    @technology = Technology.new(technology_params)

    if @technology.save
      redirect_to technologies_path, notice: "Tecnología creada exitosamente."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  # Actualizamos una tecnología.
  def update
    if @technology.update(technology_params)
      redirect_to technologies_path, notice: "Tecnología actualizada exitosamente."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # Eliminamos una tecnología.
  def destroy
    if @technology.destroy
      redirect_to technologies_path, notice: "Tecnología eliminada exitosamente."
    end
  end

  private

  def set_technology
    @technology = Technology.find(params[:id])
  end

  # Permitimos únicamente los atributos definidos para Technology.
  def technology_params
    params.require(:technology).permit(:name, :description)
  end
end