import Foundation

protocol WeatherAPIServiceProtocol {
    func fetchWeather(for city: String) async throws -> WeatherResponse
}

class WeatherAPIService: WeatherAPIServiceProtocol {
    private let networkService: NetworkServiceProtocol
    
    init(networkService: NetworkServiceProtocol) {
        self.networkService = networkService
    }
    
    func fetchWeather(for city: String) async throws -> WeatherResponse {
        let endpoint = "\(Constants.API.baseURL)/weather"
        let parameters: [String: String] = [
            "q": city,
            "appid": Constants.API.apiKey,
            "units": "metric"
        ]
        
        return try await networkService.request(endpoint: endpoint, parameters: parameters)
    }
}

