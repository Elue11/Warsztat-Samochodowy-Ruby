class AddOdebraneToSamochods < ActiveRecord::Migration[8.0]
  def change
    add_column :samochods, :odebrane, :boolean
  end
end
