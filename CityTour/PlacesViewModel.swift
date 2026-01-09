//
//  PlacesViewModel.swift
//  CityTour
//
//  Created by Manyuchi, Carrington C on 2025/12/29.
//

import Foundation
import CoreLocation

@MainActor
class PlacesViewModel: NSObject, ObservableObject {
    private let apiClient = APIClient()
    private let locationManager = CLLocationManager()
    
    override init() {
        super.init()
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization()
    }
    
    func fetchPlaces(location: CLLocation) async {
        print("DEBUG: latitude: \(location.coordinate.latitude), longitude: \(location.coordinate.longitude)")
        await apiClient.getPlaces(forKeyword: "Coffee", location: location)
    }
}

extension PlacesViewModel: CLLocationManagerDelegate {
    
    nonisolated func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        Task { @MainActor in
            print("Location error:", error)
        }
    }
    
    nonisolated func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        Task { @MainActor in
            switch manager.authorizationStatus {
            case .authorizedWhenInUse, .authorizedAlways:
                self.locationManager.requestLocation()
                print("Authorized to use location.")
            default:
                print("Authorization not granted.")
            }
        }
    }
    
    nonisolated func locationManager(didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.first else { return }
        
        Task { @MainActor in
            await fetchPlaces(location: location)
        }
    }
}
