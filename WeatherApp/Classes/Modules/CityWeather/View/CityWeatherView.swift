import SwiftUI

struct CityWeatherView: View {
    @StateObject var viewState: CityWeatherViewState
    @State private var contentAppeared: Bool = false

    var body: some View {
        ZStack {
            if viewState.isLoading {
                ProgressView()
                    .transition(.opacity)
            }
            if !viewState.isLoading, let w = viewState.weather {
                VStack(alignment: .leading, spacing: 8) {
                    Text(viewState.city).font(.title2).bold()
                    Text("\(String(format: "%.1f", w.temperatureC)) °C")
                        .font(.system(size: 42, weight: .medium))
                    Text(w.description).foregroundColor(.secondary)
                    HStack {
                        Text("Humidity: \(Int(w.humidity))%")
                        Text("Wind: \(Int(w.windKph)) kph")
                    }
                    .foregroundColor(.secondary)
                }
                .scaleEffect(contentAppeared ? 1.0 : 0.98)
                .blur(radius: contentAppeared ? 0 : 6)
                .onAppear { withAnimation(.spring(response: 0.35, dampingFraction: 0.9, blendDuration: 0.2)) { contentAppeared = true } }
                .onDisappear { withAnimation { contentAppeared = false } }
                .transition(.asymmetric(insertion: .opacity.combined(with: .move(edge: .bottom)), removal: .opacity))
            }
            if !viewState.isLoading, viewState.weather == nil {
                Text("No data")
                    .foregroundColor(.secondary)
                    .transition(.opacity)
            }
        }
        .padding()
        .navigationTitle("City Weather")
        
    }
}

struct CityWeatherView_Previews: PreviewProvider {
    static var previews: some View {
        ApplicationViewBuilder.stub.build(view: .cityWeather(city: "London"))
    }
}
