import Foundation

final class WeatherService: WeatherServiceType {
    private let apiKey: String

    init(apiKey: String) {
        self.apiKey = apiKey
    }

    func searchCities(query: String) async throws -> [City] {
        return [City(name: query, country: nil)]
    }

    func fetchCityWeather(city: String) async throws -> CityWeather {
        let encoded = city.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? city
        let urlString = "https://weather.visualcrossing.com/VisualCrossingWebServices/rest/services/timeline/\(encoded)?unitGroup=metric&key=\(apiKey)&contentType=json"
        guard let url = URL(string: urlString) else { throw URLError(.badURL) }

        let (data, response) = try await URLSession.shared.data(from: url)
        guard let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let decoded = try JSONDecoder().decode(TimelineResponse.self, from: data)
        let current = decoded.currentConditions
        return CityWeather(
            city: decoded.address,
            temperatureC: current.temp,
            description: current.conditions ?? "",
            humidity: current.humidity ?? 0,
            windKph: current.windspeed ?? 0
        )
    }
}

private struct TimelineResponse: Decodable {
    let address: String
    let currentConditions: CurrentConditions
}

private struct CurrentConditions: Decodable {
    let temp: Double
    let conditions: String?
    let humidity: Double?
    let windspeed: Double?
}

