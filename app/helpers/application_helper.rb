module ApplicationHelper
  def obrazek(marka)
    zdjecie = "#{marka.to_s.downcase.gsub(' ', '')}.jpg"
    if Rails.application.assets.load_path.find(zdjecie)
      zdjecie
    else
      "basic.jpg"
    end
  end
end