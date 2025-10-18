//
//  ApplicationViewBuilder.swift
//  WeatherApp
//
//  Created by Admin1 on 12.10.2025
//  
//

import SwiftUI

final class ApplicationViewBuilder : Assembly, ObservableObject {
    
    required init(container: Container) {
        super.init(container: container)
    }
   
    @ViewBuilder
    func build(view: Views) -> some View {
        switch view {
        case .main:
            buildMain()
        case .search:
            buildSearch()
        case .cityWeather(let city):
            buildCityWeather(city: city)
        }
    }
    
    @ViewBuilder
    fileprivate func buildMain() -> some View {
        container.resolve(MainAssembly.self).build()
    }
    
    @ViewBuilder
    fileprivate func buildSearch() -> some View {
        container.resolve(SearchAssembly.self).build()
    }
    
    @ViewBuilder
    fileprivate func buildCityWeather(city: String) -> some View {
        container.resolve(CityWeatherAssembly.self).build(city: city)
    }
    
}

extension ApplicationViewBuilder {
    
    static var stub: ApplicationViewBuilder {
        return ApplicationViewBuilder(
            container: RootApp().container
        )
    }
}
