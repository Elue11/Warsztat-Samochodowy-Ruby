# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2026_01_26_170826) do
  create_table "klients", force: :cascade do |t|
    t.string "imie"
    t.string "nazwisko"
    t.string "telefon"
    t.string "email"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "adres"
  end

  create_table "pojazds", force: :cascade do |t|
    t.string "marka"
    t.string "model"
    t.integer "rok"
    t.string "rejestracja"
    t.integer "klient_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["klient_id"], name: "index_pojazds_on_klient_id"
  end

  create_table "samochods", force: :cascade do |t|
    t.text "usterka"
    t.date "data_przyjecia"
    t.decimal "cena"
    t.boolean "naprawiony"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "notatka"
    t.boolean "odebrane"
    t.integer "pojazd_id", null: false
    t.index ["pojazd_id"], name: "index_samochods_on_pojazd_id"
  end

  add_foreign_key "pojazds", "klients"
  add_foreign_key "samochods", "pojazds"
end
