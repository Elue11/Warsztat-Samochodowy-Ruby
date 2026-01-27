require "application_system_test_case"

class PojazdsTest < ApplicationSystemTestCase
  setup do
    @pojazd = pojazds(:one)
  end

  test "visiting the index" do
    visit pojazds_url
    assert_selector "h1", text: "Pojazds"
  end

  test "should create pojazd" do
    visit pojazds_url
    click_on "New pojazd"

    fill_in "Klient", with: @pojazd.klient_id
    fill_in "Marka", with: @pojazd.marka
    fill_in "Model", with: @pojazd.model
    fill_in "Rejestracja", with: @pojazd.rejestracja
    fill_in "Rok", with: @pojazd.rok
    click_on "Create Pojazd"

    assert_text "Pojazd was successfully created"
    click_on "Back"
  end

  test "should update Pojazd" do
    visit pojazd_url(@pojazd)
    click_on "Edit this pojazd", match: :first

    fill_in "Klient", with: @pojazd.klient_id
    fill_in "Marka", with: @pojazd.marka
    fill_in "Model", with: @pojazd.model
    fill_in "Rejestracja", with: @pojazd.rejestracja
    fill_in "Rok", with: @pojazd.rok
    click_on "Update Pojazd"

    assert_text "Pojazd was successfully updated"
    click_on "Back"
  end

  test "should destroy Pojazd" do
    visit pojazd_url(@pojazd)
    click_on "Destroy this pojazd", match: :first

    assert_text "Pojazd was successfully destroyed"
  end
end
