import UIKit

class WeatherDetailViewController: UIViewController {
    
    @IBOutlet weak var cityLabel: UILabel!
    @IBOutlet weak var temperatureLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var feelsLikeLabel: UILabel!
    @IBOutlet weak var humidityLabel: UILabel!
    @IBOutlet weak var pressureLabel: UILabel!
    @IBOutlet weak var windSpeedLabel: UILabel!
    @IBOutlet weak var minTempLabel: UILabel!
    @IBOutlet weak var maxTempLabel: UILabel!
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!
    @IBOutlet weak var backButton: UIButton!
    
    var viewModel: WeatherDetailViewModelProtocol!
    var cityName: String!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBindings()
        fetchWeatherData()
    }
    
    private func setupUI() {
        title = "Weather Details"
        cityLabel.text = "Loading..."
    }
    
    private func setupBindings() {
        viewModel.onLoadingStateChanged = { [weak self] isLoading in
            DispatchQueue.main.async {
                if isLoading {
                    self?.activityIndicator.startAnimating()
                    self?.activityIndicator.isHidden = false
                } else {
                    self?.activityIndicator.stopAnimating()
                    self?.activityIndicator.isHidden = true
                }
            }
        }
        
        viewModel.onWeatherDataUpdated = { [weak self] weatherData in
            DispatchQueue.main.async {
                self?.updateUI(with: weatherData)
            }
        }
        
        viewModel.onErrorOccurred = { [weak self] errorMessage in
            DispatchQueue.main.async {
                self?.showError(errorMessage)
            }
        }
    }
    
    private func fetchWeatherData() {
        Task {
            await viewModel.fetchWeather(for: cityName)
        }
    }
    
    private func updateUI(with weatherData: WeatherDisplayData) {
        cityLabel.text = weatherData.cityName
        temperatureLabel.text = weatherData.temperature
        descriptionLabel.text = weatherData.weatherDescription
        feelsLikeLabel.text = weatherData.feelsLike
        humidityLabel.text = weatherData.humidity
        pressureLabel.text = weatherData.pressure
        windSpeedLabel.text = weatherData.windSpeed
        minTempLabel.text = weatherData.tempMin
        maxTempLabel.text = weatherData.tempMax
    }
    
    private func showError(_ message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default) { [weak self] _ in
            self?.navigationController?.popViewController(animated: true)
        })
        alert.addAction(UIAlertAction(title: "Retry", style: .default) { [weak self] _ in
            self?.fetchWeatherData()
        })
        present(alert, animated: true)
    }
    
    @IBAction func backButtonTapped(_ sender: UIButton) {
        navigationController?.popViewController(animated: true)
    }
}

