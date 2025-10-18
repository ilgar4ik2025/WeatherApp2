import Foundation

final class SearchRouter: SearchRouterProtocol {
    var navigation: any NavigationServiceType

    init(navigation: any NavigationServiceType) {
        self.navigation = navigation
    }

    func openCityWeather(city: String) {
        navigation.items.append(.cityWeather(city: city))
    }
}

