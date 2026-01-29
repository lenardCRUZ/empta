class WeatherService
  include HTTParty

  base_uri 'http://api.openweathermap.org/data/2.5'

  def initialize
    @api_key = ENV.fetch("OPENWEATHER_API_KEY", "demo")
  end

  def get_weather(city)
    mock_weather_response(city)
  end

  private

  def mock_weather_response(city)
    city = city.to_s.downcase

    case city
    when 'new york', 'chicago', 'los angeles'
      response(24.0, 65, 'partly cloudy')
    when 'london', 'paris', 'berlin'
      response(22.1, 70, 'overcast')
    else
      response(20.0, 60, 'clear sky')
    end
  end

  def response(temp, humidity, description)
    {
      'main' => {
        'temp' => temp,
        'humidity' => humidity
      },
      'weather' => [
        { 'description' => description }
      ]
    }
  end
end
