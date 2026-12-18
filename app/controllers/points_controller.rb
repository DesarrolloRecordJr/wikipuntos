class PointsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_point, only: [:show, :edit, :update, :destroy]
  before_action :load_form_data, only: [:new, :create, :edit, :update]

  # Listamos los puntos con sus relaciones.
  def index
    @points = Point.includes(:zone, :center, :technology).order(name: :asc)
    @recent_points_count = Point.where(created_at: 7.days.ago..Time.current).count
  end

  # Mostramos el detalle de un punto.
  def show
  end

  # Preparamos un nuevo punto.
  def new
    @point = Point.new
  end

  def create
    @point = Point.new(point_params)

    if @point.save
      redirect_to points_path, notice: "Punto creado exitosamente."
    else
      @wizard_step = wizard_step_for_errors
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @point.update(point_params)
      redirect_to points_path, notice: "Punto actualizado exitosamente."
    else
      @wizard_step = wizard_step_for_errors
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @point.destroy
      redirect_to points_path, notice: "Punto eliminado exitosamente."
    else
      redirect_to points_path, alert: @point.errors.full_messages.to_sentence
    end
  end

  private

  def set_point
    @point = Point.find(params[:id])
  end

  # Cargamos los datos necesarios para los formularios.
  def load_form_data
    @zones = Zone.order(name: :asc)
    @centers = Center.includes(:zone).order(name: :asc)
    @technologies = Technology.order(name: :asc)
  end

  def point_params
    params.require(:point).permit(
      :code,
      :name,
      :address,
      :phone,
      :serial,
      :cell,
      :zone_id,
      :center_id,
      :technology_id
    )
  end

  def wizard_step_for_errors
    case @point.errors.attribute_names.first
    when :zone, :zone_id, :center, :center_id
      1
    when :technology, :technology_id
      2
    when :serial, :cell
      3
    else
      0
    end
  end
end