class SamochodsController < ApplicationController
  before_action :set_samochod, only: %i[ show edit update destroy ]

  # GET /samochods or /samochods.json
  def index
    @samochods = Samochod.all
  end

  # GET /samochods/1 or /samochods/1.json
  def show
  end

  # GET /samochods/new
  def new
    @samochod = Samochod.new
  end

  # GET /samochods/1/edit
  def edit
  end

  # POST /samochods or /samochods.json
  def create
    @samochod = Samochod.new(samochod_params)

    respond_to do |format|
      if @samochod.save
        format.html { redirect_to @samochod, notice: "Samochod was successfully created." }
        format.json { render :show, status: :created, location: @samochod }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @samochod.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /samochods/1 or /samochods/1.json
  def update
    respond_to do |format|
      if @samochod.update(samochod_params)
        format.html { redirect_to @samochod, notice: "Samochod was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @samochod }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @samochod.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /samochods/1 or /samochods/1.json
  def destroy
    @samochod.destroy!

    respond_to do |format|
      format.html { redirect_to samochods_path, notice: "Samochod was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_samochod
      @samochod = Samochod.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def samochod_params
      params.require(:samochod).permit(:usterka, :data_przyjecia, :cena, :naprawiony, :notatka, :odebrane, :pojazd_id)
    end
end
