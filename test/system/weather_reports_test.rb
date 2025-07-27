require "application_system_test_case"

class WeatherReportsTest < ApplicationSystemTestCase
  setup do
    @weather_report = weather_reports(:one)
  end

  test "visiting the index" do
    visit weather_reports_url
    assert_selector "h1", text: "Weather reports"
  end

  test "should create weather report" do
    visit weather_reports_url
    click_on "New weather report"

    fill_in "City", with: @weather_report.city_id
    fill_in "Humidity", with: @weather_report.humidity
    fill_in "Reported at", with: @weather_report.reported_at
    fill_in "Temperature", with: @weather_report.temperature
    fill_in "Weather description", with: @weather_report.weather_description
    fill_in "Weather main", with: @weather_report.weather_main
    fill_in "Wind speed", with: @weather_report.wind_speed
    click_on "Create Weather report"

    assert_text "Weather report was successfully created"
    click_on "Back"
  end

  test "should update Weather report" do
    visit weather_report_url(@weather_report)
    click_on "Edit this weather report", match: :first

    fill_in "City", with: @weather_report.city_id
    fill_in "Humidity", with: @weather_report.humidity
    fill_in "Reported at", with: @weather_report.reported_at.to_s
    fill_in "Temperature", with: @weather_report.temperature
    fill_in "Weather description", with: @weather_report.weather_description
    fill_in "Weather main", with: @weather_report.weather_main
    fill_in "Wind speed", with: @weather_report.wind_speed
    click_on "Update Weather report"

    assert_text "Weather report was successfully updated"
    click_on "Back"
  end

  test "should destroy Weather report" do
    visit weather_report_url(@weather_report)
    click_on "Destroy this weather report", match: :first

    assert_text "Weather report was successfully destroyed"
  end
end
