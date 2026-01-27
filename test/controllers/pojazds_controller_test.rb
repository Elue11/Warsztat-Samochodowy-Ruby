require "test_helper"

class PojazdsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @pojazd = pojazds(:one)
  end

  test "should get index" do
    get pojazds_url
    assert_response :success
  end

  test "should get new" do
    get new_pojazd_url
    assert_response :success
  end

  test "should create pojazd" do
    assert_difference("Pojazd.count") do
      post pojazds_url, params: { pojazd: { klient_id: @pojazd.klient_id, marka: @pojazd.marka, model: @pojazd.model, rejestracja: @pojazd.rejestracja, rok: @pojazd.rok } }
    end

    assert_redirected_to pojazd_url(Pojazd.last)
  end

  test "should show pojazd" do
    get pojazd_url(@pojazd)
    assert_response :success
  end

  test "should get edit" do
    get edit_pojazd_url(@pojazd)
    assert_response :success
  end

  test "should update pojazd" do
    patch pojazd_url(@pojazd), params: { pojazd: { klient_id: @pojazd.klient_id, marka: @pojazd.marka, model: @pojazd.model, rejestracja: @pojazd.rejestracja, rok: @pojazd.rok } }
    assert_redirected_to pojazd_url(@pojazd)
  end

  test "should destroy pojazd" do
    assert_difference("Pojazd.count", -1) do
      delete pojazd_url(@pojazd)
    end

    assert_redirected_to pojazds_url
  end
end
