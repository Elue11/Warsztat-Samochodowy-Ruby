class CreateKlients < ActiveRecord::Migration[8.0]
  def change
    create_table :klients do |t|
      t.string :imie
      t.string :nazwisko
      t.string :telefon
      t.string :email

      t.timestamps
    end
  end
end
