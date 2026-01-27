class AddNotatkaToSamochods < ActiveRecord::Migration[8.0]
  def change
    add_column :samochods, :notatka, :text
  end
end
