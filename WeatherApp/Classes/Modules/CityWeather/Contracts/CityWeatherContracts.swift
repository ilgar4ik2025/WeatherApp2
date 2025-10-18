import SwiftUI

protocol CityWeatherRouterProtocol: RouterProtocol {
    func back()
}

protocol CityWeatherPresenterProtocol: PresenterProtocol {
}

protocol CityWeatherInteractorProtocol: InteractorProtocol {
    func load(city: String) async throws -> CityWeather
}

protocol CityWeatherViewStateProtocol: ViewStateProtocol {
    func set(with presenter: CityWeatherPresenterProtocol)
    func setLoading(_ isLoading: Bool)
    func showWeather(_ weather: CityWeather)
}
