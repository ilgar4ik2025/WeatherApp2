import Foundation

final class SearchPresenter: SearchPresenterProtocol {
    private let router: SearchRouterProtocol
    private let interactor: SearchInteractorProtocol
    private weak var viewState: SearchViewStateProtocol?

    private(set) var suggestions: [City] = []

    init(router: SearchRouterProtocol,
         interactor: SearchInteractorProtocol,
         viewState: SearchViewStateProtocol) {
        self.router = router
        self.interactor = interactor
        self.viewState = viewState
    }

    func onQueryChanged(_ query: String) {
        Task { [weak self] in
            guard let self = self else { return }
            do {
                let results = try await interactor.search(query: query)
                self.suggestions = results
                await MainActor.run {
                    self.viewState?.setSuggestions(results)
                }
            } catch {
                // TODO: show alert via router
            }
        }
    }

    func onSubmit() {
        let cityName = (viewState?.query ?? suggestions.first?.name) ?? ""
        guard !cityName.isEmpty else { return }
        router.openCityWeather(city: cityName)
    }
}
