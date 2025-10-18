import Foundation

final class WeatherServiceAssembly: Assembly {
    func build() -> any WeatherServiceType {
        return WeatherService(apiKey: "XD3MACLHPN5B8PB5UVR36TVPW")
    }
}

