import SwiftUI

protocol SearchRouterProtocol: RouterProtocol {
    func openCityWeather(city: String)
}

protocol SearchPresenterProtocol: PresenterProtocol {
    func onQueryChanged(_ query: String)
    func onSubmit()
    var suggestions: [City] { get }
}

protocol SearchInteractorProtocol: InteractorProtocol {
    func search(query: String) async throws -> [City]
}

protocol SearchViewStateProtocol: ViewStateProtocol {
    func set(with presenter: SearchPresenterProtocol)
    func setSuggestions(_ suggestions: [City])
    var query: String { get }
}
