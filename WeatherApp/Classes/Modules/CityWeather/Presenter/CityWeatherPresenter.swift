import Foundation

final class CityWeatherPresenter: CityWeatherPresenterProtocol {
    private let router: CityWeatherRouterProtocol
    private let interactor: CityWeatherInteractorProtocol
    private weak var viewState: CityWeatherViewStateProtocol?

    private let city: String

    init(router: CityWeatherRouterProtocol,
         interactor: CityWeatherInteractorProtocol,
         viewState: CityWeatherViewStateProtocol,
         city: String) {
        self.router = router
        self.interactor = interactor
        self.viewState = viewState
        self.city = city

        Task { [weak self] in
            await self?.load()
        }
    }

    @MainActor
    private func load() async {
        guard let viewState = self.viewState else { return }
        viewState.setLoading(true)
        do {
            let cw = try await interactor.load(city: city)
            viewState.showWeather(cw)
        } catch {
            // TODO: handle errors, show alert
            viewState.setLoading(false)
        }
    }
}
