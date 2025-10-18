import SwiftUI

struct SearchView: View {
    @StateObject var viewState: SearchViewState

    var body: some View {
        VStack(spacing: 12) {
            HStack {
                TextField("Enter city", text: $viewState.query)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .onChange(of: viewState.query) { newValue in
                        viewState.onQueryChanged(newValue)
                    }
                Button("Search") {
                    viewState.onSubmit()
                }
                .buttonStyle(.borderedProminent)
            }

            if viewState.isLoading { ProgressView().transition(.opacity) }

            ScrollView {
                LazyVStack(alignment: .leading, spacing: 8) {
                    ForEach(viewState.suggestions) { city in
                        Button(action: {
                            viewState.query = city.name
                            viewState.onSubmit()
                        }) {
                            HStack {
                                Text(city.name)
                                if let c = city.country { Text(c).foregroundColor(.secondary) }
                            }
                        }
                        .padding(.vertical, 4)
                        .transition(.opacity)
                    }
                }
            }
        }
        .padding()
        .navigationTitle("Weather Search")
    }
}

struct SearchView_Previews: PreviewProvider {
    static var previews: some View {
        ApplicationViewBuilder.stub.build(view: .search)
    }
}
