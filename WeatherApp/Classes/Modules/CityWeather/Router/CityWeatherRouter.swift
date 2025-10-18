import Foundation

final class CityWeatherRouter: CityWeatherRouterProtocol {
    var navigation: any NavigationServiceType

    init(navigation: any NavigationServiceType) {
        self.navigation = navigation
    }

    func back() {
        if !navigation.items.isEmpty { navigation.items.removeLast() }
    }
}

