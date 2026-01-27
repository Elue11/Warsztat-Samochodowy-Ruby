class Klient < ApplicationRecord
  has_many :pojazds, dependent: :destroy
  
  validates :imie, :nazwisko, :telefon, presence: true

  def pelne_imie
    "#{imie} #{nazwisko} (#{telefon})"
  end
end