import SwiftUI

final class CityWeatherAssembly: Assembly {
    func build(city: String) -> some View {
        let navigation = container.resolve(NavigationAssembly.self).build()
        let weatherService = container.resolve(WeatherServiceAssembly.self).build()

        let router = CityWeatherRouter(navigation: navigation)
        let interactor = CityWeatherInteractor(weatherService: weatherService)
        let viewState = CityWeatherViewState(city: city)
        let presenter = CityWeatherPresenter(router: router, interactor: interactor, viewState: viewState, city: city)

        viewState.set(with: presenter)

        return CityWeatherView(viewState: viewState)
    }
}

