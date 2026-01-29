class Api::V1::WeatherController < Api::V1::BaseController
  def show
    city = params[:city]
    return render json: { error: "City is required" }, status: :bad_request if city.blank?

    weather_data = WeatherService.new.get_weather(city)
    temperature = weather_data.dig('main', 'temp')

    render json: {
      city: city,
      temperature_celsius: temperature,
      temperature_fahrenheit: celsius_to_fahrenheit(temperature),
      description: weather_data.dig('weather', 0, 'description'),
      humidity: weather_data.dig('main', 'humidity')
    }
  rescue => e
    Rails.logger.error e.message
    Rails.logger.error e.backtrace.first(5)
    raise e
  end

  private

  def celsius_to_fahrenheit(celsius)
    (celsius.to_f * 9.0 / 5.0) + 32
  end
end
