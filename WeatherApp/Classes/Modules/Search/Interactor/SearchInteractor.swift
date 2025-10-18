import Foundation

final class SearchInteractor: SearchInteractorProtocol {
    private let weatherService: any WeatherServiceType

    init(weatherService: any WeatherServiceType) {
        self.weatherService = weatherService
    }

    func search(query: String) async throws -> [City] {
        try await weatherService.searchCities(query: query)
    }
}

