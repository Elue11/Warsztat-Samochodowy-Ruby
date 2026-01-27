class CreateSamochods < ActiveRecord::Migration[8.0]
  def change
    create_table :samochods do |t|
      t.string :marka
      t.string :model
      t.integer :rok
      t.text :usterka
      t.date :data_przyjecia
      t.decimal :cena
      t.boolean :naprawiony

      t.timestamps
    end
  end
end
