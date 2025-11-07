import XCTest
@testable import WeatherDemoApp

final class WeatherDetailViewModelTests: XCTestCase {
    
    var sut: WeatherDetailViewModel!
    var mockAPIService: MockWeatherAPIService!
    
    override func setUp() {
        super.setUp()
        mockAPIService = MockWeatherAPIService()
        sut = WeatherDetailViewModel(weatherAPIService: mockAPIService)
    }
    
    override func tearDown() {
        sut = nil
        mockAPIService = nil
        super.tearDown()
    }
    
    func testFetchWeather_WithValidCity_ShouldReturnWeatherData() async {
        let cityName = "London"
        let mockResponse = MockDataFactory.createMockWeatherResponse(cityName: cityName)
        mockAPIService.shouldSucceed = true
        mockAPIService.mockWeatherResponse = mockResponse
        
        var loadingStates: [Bool] = []
        sut.onLoadingStateChanged = { isLoading in
            loadingStates.append(isLoading)
        }
        
        var receivedData: WeatherDisplayData?
        sut.onWeatherDataUpdated = { data in
            receivedData = data
        }
        
        await sut.fetchWeather(for: cityName)
        
        XCTAssertNotNil(sut.weatherData)
        XCTAssertEqual(sut.weatherData?.cityName, cityName)
        XCTAssertFalse(sut.isLoading)
        XCTAssertNil(sut.errorMessage)
        XCTAssertNotNil(receivedData)
        XCTAssertEqual(loadingStates, [true, false])
    }
    
    func testFetchWeather_WithNetworkError_ShouldReturnError() async {
        let cityName = "InvalidCity"
        mockAPIService.shouldSucceed = false
        mockAPIService.mockError = NetworkError.serverError("City not found")
        
        var errorOccurred = false
        var errorMsg: String?
        sut.onErrorOccurred = { message in
            errorOccurred = true
            errorMsg = message
        }
        
        await sut.fetchWeather(for: cityName)
        
        XCTAssertNil(sut.weatherData)
        XCTAssertFalse(sut.isLoading)
        XCTAssertNotNil(sut.errorMessage)
        XCTAssertTrue(errorOccurred)
        XCTAssertNotNil(errorMsg)
    }
    
    func testFetchWeather_ShouldSetLoadingStateCorrectly() async {
        let cityName = "London"
        let mockResponse = MockDataFactory.createMockWeatherResponse(cityName: cityName)
        mockAPIService.shouldSucceed = true
        mockAPIService.mockWeatherResponse = mockResponse
        
        var loadingStates: [Bool] = []
        sut.onLoadingStateChanged = { isLoading in
            loadingStates.append(isLoading)
        }
        
        await sut.fetchWeather(for: cityName)
        
        XCTAssertEqual(loadingStates.count, 2)
        XCTAssertEqual(loadingStates.first, true)
        XCTAssertEqual(loadingStates.last, false)
        XCTAssertFalse(sut.isLoading)
    }
    
    func testFetchWeather_OnError_ShouldSetLoadingToFalse() async {
        let cityName = "InvalidCity"
        mockAPIService.shouldSucceed = false
        mockAPIService.mockError = NetworkError.noData
        
        await sut.fetchWeather(for: cityName)
        
        XCTAssertFalse(sut.isLoading)
    }
    
    func testWeatherDisplayData_FormatsCorrectly() async {
        let mockResponse = MockDataFactory.createMockWeatherResponse(cityName: "Tokyo")
        mockAPIService.shouldSucceed = true
        mockAPIService.mockWeatherResponse = mockResponse
        
        await sut.fetchWeather(for: "Tokyo")
        
        guard let weatherData = sut.weatherData else {
            XCTFail("Weather data should not be nil")
            return
        }
        
        XCTAssertEqual(weatherData.cityName, "Tokyo")
        XCTAssertTrue(weatherData.temperature.contains("°C"))
        XCTAssertTrue(weatherData.feelsLike.contains("°C"))
        XCTAssertTrue(weatherData.humidity.contains("%"))
        XCTAssertTrue(weatherData.pressure.contains("hPa"))
        XCTAssertTrue(weatherData.windSpeed.contains("m/s"))
        XCTAssertFalse(weatherData.weatherDescription.isEmpty)
    }
    
    func testFetchWeather_CallsOnWeatherDataUpdated() async {
        let cityName = "Paris"
        let mockResponse = MockDataFactory.createMockWeatherResponse(cityName: cityName)
        mockAPIService.shouldSucceed = true
        mockAPIService.mockWeatherResponse = mockResponse
        
        var callbackCalled = false
        sut.onWeatherDataUpdated = { _ in
            callbackCalled = true
        }
        
        await sut.fetchWeather(for: cityName)
        
        XCTAssertTrue(callbackCalled)
    }
    
    func testFetchWeather_OnError_CallsOnErrorOccurred() async {
        let cityName = "InvalidCity"
        mockAPIService.shouldSucceed = false
        
        var callbackCalled = false
        sut.onErrorOccurred = { _ in
            callbackCalled = true
        }
        
        await sut.fetchWeather(for: cityName)
        
        XCTAssertTrue(callbackCalled)
    }
}

