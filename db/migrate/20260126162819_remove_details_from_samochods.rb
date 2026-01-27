class RemoveDetailsFromSamochods < ActiveRecord::Migration[8.0]
  def change
    remove_column :samochods, :marka, :string
    remove_column :samochods, :model, :string
    remove_column :samochods, :rok, :integer
    remove_column :samochods, :rejestracja, :string
    remove_column :samochods, :klient_id, :integer
  end
end
