import Foundation

protocol HomeViewModelProtocol {
    var favoriteCity: String? { get }
    func loadFavoriteCity()
    func saveFavoriteCity(_ city: String)
    func validateCityName(_ city: String) -> Bool
}

class HomeViewModel: HomeViewModelProtocol {
    
    private let storageService: StorageServiceProtocol
    private(set) var favoriteCity: String?
    
    init(storageService: StorageServiceProtocol) {
        self.storageService = storageService
    }
    
    func loadFavoriteCity() {
        favoriteCity = storageService.getFavoriteCity()
    }
    
    func saveFavoriteCity(_ city: String) {
        guard !city.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        storageService.save(city: city)
        favoriteCity = city
    }
    
    func validateCityName(_ city: String) -> Bool {
        let trimmedCity = city.trimmingCharacters(in: .whitespaces)
        return !trimmedCity.isEmpty && trimmedCity.count >= 2
    }
}

