import Foundation

struct WeatherResponse: Codable {
    let coord: Coordinates?
    let weather: [Weather]
    let base: String?
    let main: MainWeather
    let visibility: Int?
    let wind: Wind?
    let clouds: Clouds?
    let dt: Int?
    let sys: System?
    let timezone: Int?
    let id: Int?
    let name: String
    let cod: Int?
}

struct Coordinates: Codable {
    let lon: Double
    let lat: Double
}

struct Weather: Codable {
    let id: Int
    let main: String
    let description: String
    let icon: String
}

struct MainWeather: Codable {
    let temp: Double
    let feelsLike: Double
    let tempMin: Double
    let tempMax: Double
    let pressure: Int
    let humidity: Int
}

struct Wind: Codable {
    let speed: Double
    let deg: Int?
}

struct Clouds: Codable {
    let all: Int
}

struct System: Codable {
    let type: Int?
    let id: Int?
    let country: String?
    let sunrise: Int?
    let sunset: Int?
}

struct WeatherDisplayData {
    let cityName: String
    let temperature: String
    let feelsLike: String
    let weatherDescription: String
    let humidity: String
    let pressure: String
    let windSpeed: String
    let tempMin: String
    let tempMax: String
    
    init(from response: WeatherResponse) {
        self.cityName = response.name
        self.temperature = String(format: "%.1f°C", response.main.temp)
        self.feelsLike = String(format: "%.1f°C", response.main.feelsLike)
        self.weatherDescription = response.weather.first?.description.capitalized ?? "N/A"
        self.humidity = "\(response.main.humidity)%"
        self.pressure = "\(response.main.pressure) hPa"
        self.windSpeed = String(format: "%.1f m/s", response.wind?.speed ?? 0.0)
        self.tempMin = String(format: "%.1f°C", response.main.tempMin)
        self.tempMax = String(format: "%.1f°C", response.main.tempMax)
    }
}

