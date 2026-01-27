json.extract! klient, :id, :imie, :nazwisko, :telefon, :email, :created_at, :updated_at
json.url klient_url(klient, format: :json)
