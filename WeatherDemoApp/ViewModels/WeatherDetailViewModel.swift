import Foundation

protocol WeatherDetailViewModelProtocol {
    var weatherData: WeatherDisplayData? { get }
    var isLoading: Bool { get }
    var errorMessage: String? { get }
    var onLoadingStateChanged: ((Bool) -> Void)? { get set }
    var onWeatherDataUpdated: ((WeatherDisplayData) -> Void)? { get set }
    var onErrorOccurred: ((String) -> Void)? { get set }
    func fetchWeather(for city: String) async
}

class WeatherDetailViewModel: WeatherDetailViewModelProtocol {
    
    private let weatherAPIService: WeatherAPIServiceProtocol
    private(set) var weatherData: WeatherDisplayData?
    private(set) var isLoading: Bool = false
    private(set) var errorMessage: String?
    
    var onLoadingStateChanged: ((Bool) -> Void)?
    var onWeatherDataUpdated: ((WeatherDisplayData) -> Void)?
    var onErrorOccurred: ((String) -> Void)?
    
    init(weatherAPIService: WeatherAPIServiceProtocol) {
        self.weatherAPIService = weatherAPIService
    }
    
    @MainActor
    func fetchWeather(for city: String) async {
        isLoading = true
        errorMessage = nil
        onLoadingStateChanged?(true)
        
        do {
            let response = try await weatherAPIService.fetchWeather(for: city)
            let displayData = WeatherDisplayData(from: response)
            
            weatherData = displayData
            isLoading = false
            
            onLoadingStateChanged?(false)
            onWeatherDataUpdated?(displayData)
        } catch {
            isLoading = false
            errorMessage = error.localizedDescription
            
            onLoadingStateChanged?(false)
            onErrorOccurred?(error.localizedDescription)
        }
    }
}

