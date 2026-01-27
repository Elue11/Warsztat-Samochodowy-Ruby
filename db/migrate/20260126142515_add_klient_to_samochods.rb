class AddKlientToSamochods < ActiveRecord::Migration[8.0]
  def change
    add_reference :samochods, :klient, null: false, foreign_key: true
  end
end
