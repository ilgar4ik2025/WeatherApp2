//
//  MainView.swift
//  WeatherApp
//
//  Created by Admin1 on 12.10.2025
//  
//

import SwiftUI

struct MainView: View {
           
    @StateObject var viewState: MainViewState
    @State private var appeared = false
    
    var body: some View {
        Text("Hello iOS")
            .opacity(appeared ? 1 : 0)
            .onAppear { withAnimation(.easeInOut(duration: 0.25)) { appeared = true } }
    }
}

struct MainPreviews: PreviewProvider {
    static var previews: some View {
        ApplicationViewBuilder.stub.build(view: .main)
    }
}
