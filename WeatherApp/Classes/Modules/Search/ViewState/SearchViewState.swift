import SwiftUI

final class SearchViewState: ObservableObject, SearchViewStateProtocol {
    private var presenter: SearchPresenterProtocol?

    @Published var query: String = ""
    @Published var suggestions: [City] = []
    @Published var isLoading: Bool = false

    func set(with presenter: SearchPresenterProtocol) {
        self.presenter = presenter
        self.suggestions = presenter.suggestions
    }

    func onSubmit() {
        presenter?.onSubmit()
    }

    func onQueryChanged(_ q: String) {
        presenter?.onQueryChanged(q)
    }
}

extension SearchViewState {
    @MainActor
    func setSuggestions(_ suggestions: [City]) {
        withAnimation {
            self.suggestions = suggestions
        }
    }
}
