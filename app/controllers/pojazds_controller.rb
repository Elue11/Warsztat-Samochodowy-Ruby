class PojazdsController < ApplicationController
  before_action :set_pojazd, only: %i[ show edit update destroy ]

  # GET /pojazds or /pojazds.json
  def index
    @pojazds = Pojazd.all
  end

  # GET /pojazds/1 or /pojazds/1.json
  def show
  end

  # GET /pojazds/new
  def new
    @pojazd = Pojazd.new
  end

  # GET /pojazds/1/edit
  def edit
  end

  # POST /pojazds or /pojazds.json
  def create
    @pojazd = Pojazd.new(pojazd_params)

    respond_to do |format|
      if @pojazd.save
        format.html { redirect_to @pojazd, notice: "Pojazd was successfully created." }
        format.json { render :show, status: :created, location: @pojazd }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @pojazd.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /pojazds/1 or /pojazds/1.json
  def update
    respond_to do |format|
      if @pojazd.update(pojazd_params)
        format.html { redirect_to @pojazd, notice: "Pojazd was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @pojazd }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @pojazd.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /pojazds/1 or /pojazds/1.json
  def destroy
    @pojazd.destroy!

    respond_to do |format|
      format.html { redirect_to pojazds_path, notice: "Pojazd was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_pojazd
      @pojazd = Pojazd.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def pojazd_params
      params.expect(pojazd: [ :marka, :model, :rok, :rejestracja, :klient_id ])
    end
end
