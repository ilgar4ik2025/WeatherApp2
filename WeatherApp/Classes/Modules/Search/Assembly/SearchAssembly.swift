import SwiftUI

final class SearchAssembly: Assembly {
    func build() -> some View {
        let navigation = container.resolve(NavigationAssembly.self).build()
        let weatherService = container.resolve(WeatherServiceAssembly.self).build()

        let router = SearchRouter(navigation: navigation)
        let interactor = SearchInteractor(weatherService: weatherService)
        let viewState = SearchViewState()
        let presenter = SearchPresenter(router: router, interactor: interactor, viewState: viewState)

        viewState.set(with: presenter)

        return SearchView(viewState: viewState)
    }
}

