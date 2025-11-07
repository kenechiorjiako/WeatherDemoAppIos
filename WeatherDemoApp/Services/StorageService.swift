import Foundation

protocol StorageServiceProtocol {
    func save(city: String)
    func getFavoriteCity() -> String?
    func clearFavoriteCity()
}

class UserDefaultsStorage: StorageServiceProtocol {
    private let userDefaults: UserDefaults
    
    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }
    
    func save(city: String) {
        userDefaults.set(city, forKey: Constants.Storage.favoriteCityKey)
    }
    
    func getFavoriteCity() -> String? {
        return userDefaults.string(forKey: Constants.Storage.favoriteCityKey)
    }
    
    func clearFavoriteCity() {
        userDefaults.removeObject(forKey: Constants.Storage.favoriteCityKey)
    }
}

