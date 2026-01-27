class RemoveOldClientDataFromSamochods < ActiveRecord::Migration[8.0]
  def change
    remove_column :samochods, :imie, :string
    remove_column :samochods, :nazwisko, :string
    remove_column :samochods, :telefon, :string
  end
end
