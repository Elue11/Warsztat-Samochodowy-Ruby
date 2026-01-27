class Pojazd < ApplicationRecord
  belongs_to :klient
  has_many :samochods, dependent: :destroy

  validates :marka, :model, :rejestracja, presence: true

  def nazwa_wyswietlana
    "#{marka} #{model} (#{rejestracja.upcase})"
  end
end