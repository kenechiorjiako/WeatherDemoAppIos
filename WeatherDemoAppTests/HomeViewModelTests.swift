import XCTest
@testable import WeatherDemoApp

final class HomeViewModelTests: XCTestCase {
    
    var sut: HomeViewModel!
    var mockStorage: MockStorageService!
    
    override func setUp() {
        super.setUp()
        mockStorage = MockStorageService()
        sut = HomeViewModel(storageService: mockStorage)
    }
    
    override func tearDown() {
        sut = nil
        mockStorage = nil
        super.tearDown()
    }
    
    func testLoadFavoriteCity_WhenCityExists_ShouldLoadCity() {
        mockStorage.shouldReturnFavorite = true
        mockStorage.favoriteCity = "London"
        
        sut.loadFavoriteCity()
        
        XCTAssertEqual(sut.favoriteCity, "London")
    }
    
    func testLoadFavoriteCity_WhenNoCityExists_ShouldReturnNil() {
        mockStorage.shouldReturnFavorite = false
        
        sut.loadFavoriteCity()
        
        XCTAssertNil(sut.favoriteCity)
    }
    
    func testSaveFavoriteCity_WithValidCity_ShouldSaveToStorage() {
        let cityName = "Paris"
        
        sut.saveFavoriteCity(cityName)
        
        XCTAssertEqual(mockStorage.savedCity, cityName)
        XCTAssertEqual(sut.favoriteCity, cityName)
    }
    
    func testSaveFavoriteCity_WithEmptyCity_ShouldNotSave() {
        let cityName = ""
        
        sut.saveFavoriteCity(cityName)
        
        XCTAssertNil(mockStorage.savedCity)
    }
    
    func testSaveFavoriteCity_WithWhitespaceCity_ShouldNotSave() {
        let cityName = "   "
        
        sut.saveFavoriteCity(cityName)
        
        XCTAssertNil(mockStorage.savedCity)
    }
    
    func testValidateCityName_WithValidName_ShouldReturnTrue() {
        let validNames = ["London", "New York", "Paris", "Tokyo"]
        
        for name in validNames {
            XCTAssertTrue(sut.validateCityName(name), "Failed for city: \(name)")
        }
    }
    
    func testValidateCityName_WithEmptyName_ShouldReturnFalse() {
        let cityName = ""
        
        let result = sut.validateCityName(cityName)
        
        XCTAssertFalse(result)
    }
    
    func testValidateCityName_WithSingleCharacter_ShouldReturnFalse() {
        let cityName = "A"
        
        let result = sut.validateCityName(cityName)
        
        XCTAssertFalse(result)
    }
    
    func testValidateCityName_WithWhitespace_ShouldReturnFalse() {
        let cityName = "   "
        
        let result = sut.validateCityName(cityName)
        
        XCTAssertFalse(result)
    }
    
    func testValidateCityName_WithTwoCharacters_ShouldReturnTrue() {
        let cityName = "LA"
        
        let result = sut.validateCityName(cityName)
        
        XCTAssertTrue(result)
    }
    
    func testSaveAndLoadFavoriteCity_ShouldPersist() {
        let cityName = "Berlin"
        mockStorage.shouldReturnFavorite = true
        
        sut.saveFavoriteCity(cityName)
        mockStorage.favoriteCity = mockStorage.savedCity
        sut.loadFavoriteCity()
        
        XCTAssertEqual(sut.favoriteCity, cityName)
    }
}

