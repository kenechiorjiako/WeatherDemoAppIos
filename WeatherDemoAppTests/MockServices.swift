import Foundation
@testable import WeatherDemoApp

class MockStorageService: StorageServiceProtocol {
    var savedCity: String?
    var shouldReturnFavorite: Bool = false
    var favoriteCity: String?
    
    func save(city: String) {
        savedCity = city
    }
    
    func getFavoriteCity() -> String? {
        return shouldReturnFavorite ? favoriteCity : nil
    }
    
    func clearFavoriteCity() {
        savedCity = nil
        favoriteCity = nil
    }
}

class MockNetworkService: NetworkServiceProtocol {
    var shouldSucceed: Bool = true
    var mockResponse: Any?
    var mockError: Error?
    
    func request<T: Decodable>(endpoint: String, parameters: [String: String]) async throws -> T {
        if !shouldSucceed {
            throw mockError ?? NetworkError.serverError("Mock error")
        }
        
        if let response = mockResponse as? T {
            return response
        }
        
        throw NetworkError.decodingError
    }
}

class MockWeatherAPIService: WeatherAPIServiceProtocol {
    var shouldSucceed: Bool = true
    var mockWeatherResponse: WeatherResponse?
    var mockError: Error?
    
    func fetchWeather(for city: String) async throws -> WeatherResponse {
        if !shouldSucceed {
            throw mockError ?? NetworkError.serverError("Mock error")
        }
        
        if let response = mockWeatherResponse {
            return response
        }
        
        throw NetworkError.noData
    }
}

struct MockDataFactory {
    static func createMockWeatherResponse(cityName: String = "London") -> WeatherResponse {
        return WeatherResponse(
            coord: Coordinates(lon: -0.1257, lat: 51.5085),
            weather: [
                Weather(id: 800, main: "Clear", description: "clear sky", icon: "01d")
            ],
            base: "stations",
            main: MainWeather(
                temp: 15.5,
                feelsLike: 14.2,
                tempMin: 13.0,
                tempMax: 18.0,
                pressure: 1013,
                humidity: 72
            ),
            visibility: 10000,
            wind: Wind(speed: 3.5, deg: 220),
            clouds: Clouds(all: 0),
            dt: 1699286400,
            sys: System(type: 2, id: 2019646, country: "GB", sunrise: 1699254000, sunset: 1699288800),
            timezone: 0,
            id: 2643743,
            name: cityName,
            cod: 200
        )
    }
}

