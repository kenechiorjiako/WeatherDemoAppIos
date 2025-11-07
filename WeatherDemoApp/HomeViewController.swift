import UIKit

class HomeViewController: UIViewController {
    
    @IBOutlet weak var cityTextField: UITextField!
    @IBOutlet weak var searchButton: UIButton!
    @IBOutlet weak var saveFavoriteButton: UIButton!
    
    var viewModel: HomeViewModelProtocol!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        loadFavoriteCity()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
    }
    
    private func setupUI() {
        title = "Weather App"
        cityTextField.delegate = self
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        view.addGestureRecognizer(tapGesture)
    }
    
    private func loadFavoriteCity() {
        viewModel.loadFavoriteCity()
        if let favoriteCity = viewModel.favoriteCity {
            cityTextField.text = favoriteCity
        }
    }
    
    @IBAction func searchButtonTapped(_ sender: UIButton) {
        guard let cityName = cityTextField.text,
              viewModel.validateCityName(cityName) else {
            showAlert(title: "Invalid Input", message: "Please enter a valid city name (at least 2 characters).")
            return
        }
        
        navigateToWeatherDetail(with: cityName)
    }
    
    @IBAction func saveFavoriteButtonTapped(_ sender: UIButton) {
        guard let cityName = cityTextField.text,
              viewModel.validateCityName(cityName) else {
            showAlert(title: "Invalid Input", message: "Please enter a valid city name to save as favorite.")
            return
        }
        
        viewModel.saveFavoriteCity(cityName)
        showAlert(title: "Success", message: "\(cityName) has been saved as your favorite city!")
    }
    
    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }
    
    private func navigateToWeatherDetail(with cityName: String) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        guard let detailVC = storyboard.instantiateViewController(withIdentifier: "WeatherDetailViewController") as? WeatherDetailViewController else {
            return
        }
        
        let networkService = NetworkService()
        let weatherAPIService = WeatherAPIService(networkService: networkService)
        let weatherViewModel = WeatherDetailViewModel(weatherAPIService: weatherAPIService)
        
        detailVC.viewModel = weatherViewModel
        detailVC.cityName = cityName
        
        navigationController?.pushViewController(detailVC, animated: true)
    }
    
    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

extension HomeViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        searchButtonTapped(searchButton)
        return true
    }
}

