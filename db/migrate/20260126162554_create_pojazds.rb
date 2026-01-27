class CreatePojazds < ActiveRecord::Migration[8.0]
  def change
    create_table :pojazds do |t|
      t.string :marka
      t.string :model
      t.integer :rok
      t.string :rejestracja
      t.references :klient, null: false, foreign_key: true

      t.timestamps
    end
  end
end
