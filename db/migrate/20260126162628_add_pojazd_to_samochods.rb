class AddPojazdToSamochods < ActiveRecord::Migration[8.0]
  def change
    add_reference :samochods, :pojazd, null: false, foreign_key: true
  end
end
