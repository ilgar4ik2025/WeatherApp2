import Foundation

final class CityWeatherInteractor: CityWeatherInteractorProtocol {
    private let weatherService: any WeatherServiceType

    init(weatherService: any WeatherServiceType) {
        self.weatherService = weatherService
    }

    func load(city: String) async throws -> CityWeather {
        try await weatherService.fetchCityWeather(city: city)
    }
}

