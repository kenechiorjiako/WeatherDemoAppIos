# WeatherDemoApp

A simple iOS weather application built with Swift and UIKit that allows users to search for weather information by city name.

## Features

- Search weather by city name
- Save favorite city for quick access
- Display detailed weather information including:
  - Temperature and feels-like temperature
  - Weather description
  - Humidity, pressure, and wind speed
  - Min/max temperature

## Architecture

The app follows MVVM (Model-View-ViewModel) architecture pattern with dependency injection:

- **Models**: Weather data structures
- **Views**: ViewControllers (HomeViewController, WeatherDetailViewController, SplashViewController)
- **ViewModels**: Business logic and data binding (HomeViewModel, WeatherDetailViewModel)
- **Services**: Network and storage services (NetworkService, WeatherAPIService, StorageService)

## Requirements

- iOS 13.0+
- Xcode 12.0+
- Swift 5.0+

## Setup

1. Clone the repository
2. Open `WeatherDemoApp.xcodeproj` in Xcode
3. Build and run the project

## API

This app uses the OpenWeatherMap API. Make sure to configure your API key in `Constants.swift` if needed.

## Testing

The project includes unit tests for ViewModels and mock services for testing.

## License

This project is available for personal use.

