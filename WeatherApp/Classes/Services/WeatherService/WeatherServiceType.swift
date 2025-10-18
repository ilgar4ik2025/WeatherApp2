import Foundation

protocol WeatherServiceType {
    func searchCities(query: String) async throws -> [City]
    func fetchCityWeather(city: String) async throws -> CityWeather
}

struct City: Identifiable, Equatable, Hashable {
    let id = UUID()
    let name: String
    let country: String?
}

struct CityWeather: Equatable, Hashable {
    let city: String
    let temperatureC: Double
    let description: String
    let humidity: Double
    let windKph: Double
}

