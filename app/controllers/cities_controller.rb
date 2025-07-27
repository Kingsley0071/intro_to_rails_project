class CitiesController < ApplicationController
  before_action :set_city, only: %i[ show edit update destroy ]

  def index
    @cities = City.all

    if params[:search].present?
      @cities = @cities.where("LOWER(name) LIKE ?", "%#{params[:search].downcase}%")
    end

    if params[:country].present?
      @cities = @cities.where(country: params[:country])
    end

    @cities = @cities.order(:name).page(params[:page]).per(10)
  end

  def show
    @city = City.find(params[:id])
  end

  def new
    @city = City.new
  end

  def edit
  end

  def create
    @city = City.new(city_params)

    respond_to do |format|
      if @city.save
        format.html { redirect_to @city, notice: "City was successfully created." }
        format.json { render :show, status: :created, location: @city }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @city.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @city.update(city_params)
        format.html { redirect_to @city, notice: "City was successfully updated." }
        format.json { render :show, status: :ok, location: @city }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @city.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @city.destroy!

    respond_to do |format|
      format.html { redirect_to cities_path, status: :see_other, notice: "City was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private

    def set_city
      @city = City.find(params[:id])
    end

    def city_params
      params.require(:city).permit(:name, :country, :latitude, :longitude)
    end
end
