import SwiftUI

final class CityWeatherViewState: ObservableObject, CityWeatherViewStateProtocol {
    private var presenter: CityWeatherPresenterProtocol?

    @Published var city: String
    @Published var weather: CityWeather?
    @Published var isLoading: Bool = true

    init(city: String) {
        self.city = city
    }

    func set(with presenter: CityWeatherPresenterProtocol) {
        self.presenter = presenter
    }

    @MainActor
    func setLoading(_ isLoading: Bool) {
        withAnimation { self.isLoading = isLoading }
    }

    @MainActor
    func showWeather(_ weather: CityWeather) {
        withAnimation {
            self.weather = weather
            self.isLoading = false
        }
    }
}
