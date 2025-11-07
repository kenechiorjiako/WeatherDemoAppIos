import UIKit

class SplashViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        navigateToHome()
    }
    
    private func setupUI() {
        view.backgroundColor = .systemBackground
    }
    
    private func navigateToHome() {
        DispatchQueue.main.asyncAfter(deadline: .now() + Constants.UI.splashDuration) { [weak self] in
            self?.transitionToHome()
        }
    }
    
    private func transitionToHome() {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        guard let homeVC = storyboard.instantiateViewController(withIdentifier: "HomeViewController") as? HomeViewController else {
            return
        }
        
        let storage = UserDefaultsStorage()
        let homeViewModel = HomeViewModel(storageService: storage)
        homeVC.viewModel = homeViewModel
        
        let navigationController = UINavigationController(rootViewController: homeVC)
        navigationController.modalPresentationStyle = .fullScreen
        navigationController.modalTransitionStyle = .crossDissolve
        
        present(navigationController, animated: true)
    }
}

