class AddDaneKlientaToSamochods < ActiveRecord::Migration[8.0]
  def change
    add_column :samochods, :imie, :string
    add_column :samochods, :nazwisko, :string
    add_column :samochods, :telefon, :string
  end
end
