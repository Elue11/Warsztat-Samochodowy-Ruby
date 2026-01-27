class KlientsController < ApplicationController
  before_action :set_klient, only: %i[ show edit update destroy ]

  # GET /klients or /klients.json
  def index
    @klients = Klient.all
  end

  # GET /klients/1 or /klients/1.json
  def show
  end

  # GET /klients/new
  def new
    @klient = Klient.new
  end

  # GET /klients/1/edit
  def edit
  end

  # POST /klients or /klients.json
  def create
    @klient = Klient.new(klient_params)

    respond_to do |format|
      if @klient.save
        format.html { redirect_to @klient, notice: "Klient was successfully created." }
        format.json { render :show, status: :created, location: @klient }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @klient.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /klients/1 or /klients/1.json
  def update
    respond_to do |format|
      if @klient.update(klient_params)
        format.html { redirect_to @klient, notice: "Klient was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @klient }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @klient.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /klients/1 or /klients/1.json
  def destroy
    @klient.destroy!

    respond_to do |format|
      format.html { redirect_to klients_path, notice: "Klient was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_klient
      @klient = Klient.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def klient_params
      params.require(:klient).permit(:imie, :nazwisko, :telefon, :email, :adres)
    end
end
