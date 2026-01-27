class AddRejestracjaToSamochody < ActiveRecord::Migration[7.1]
  def change
    add_column :samochods, :rejestracja, :string
  end
end