//
//  ContentView.swift
//  CityTour
//
//  Created by Manyuchi, Carrington C on 2025/12/29.
//

import SwiftUI

struct ContentView: View {
    
    let apiClient = APIClient()
    
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .task {
            await apiClient.getPlaces(forKeyword: "Coffee", latitude: 40.741895, longitude: -73.989308)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
