class Samochod < ApplicationRecord
  belongs_to :pojazd
  
  validates :pojazd_id, presence: true
end