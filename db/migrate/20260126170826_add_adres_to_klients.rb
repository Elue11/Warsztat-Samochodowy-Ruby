class AddAdresToKlients < ActiveRecord::Migration[8.0]
  def change
    add_column :klients, :adres, :string
  end
end
