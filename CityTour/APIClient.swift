//
//  APIClient.swift
//  CityTour
//
//  Created by Manyuchi, Carrington C on 2025/12/29.
//

import Foundation
import CoreLocation

class APIClient {
    private let baseURL = "https://maps.googleapis.com/maps/api/place/nearbysearch/json"
    private let googlePlacesKey = "AIzaSyAf1Ww2gV2IPX-k6qXgKMstFNDXOG_BWUw"
    
    private func responseType(statusCode: Int) -> ResponseType {
        switch statusCode {
        case 100..<200:
            print("Informational")
            return .informational
        case 200..<300:
            print("Success")
            return .success
        case 300..<400:
            print("Redirection")
            return .redirection
        case 400..<500:
            print("Bad Request")
            return .clientError
        case 500..<600:
            print("Internal Server Error")
            return .serverError
        default:
            print("UNknown error")
            return .undefined
        }
    }
    
    func getPlaces(forKeyword keyword: String, location: CLLocation) async {
        guard let url = createURL(location: location, keyword: keyword) else {
            return
        }
        
        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            
            guard let response = response as? HTTPURLResponse else {
                return
            }
            
            let responseType = responseType(statusCode: response.statusCode)
            switch responseType {
            case .success:
                let decodedJSON = try JSONDecoder().decode(PlacesResponseModel.self, from: data)
                print(decodedJSON)
                
                
                
                
                
            } catch {
                print(error.localizedDescription)
            }
            
        }
        
        private func createURL(location: CLLocation, keyword: String) -> URL? {
            var urlComponents = URLComponents(string: baseURL)
            var queryItems: [URLQueryItem] = []
            
            queryItems.append(URLQueryItem(name: "location", value: "\(location.coordinate.latitude),\(location.coordinate.longitude)"))
            queryItems.append(URLQueryItem(name: "rankby", value: "distance"))
            queryItems.append(URLQueryItem(name: "keyword", value: keyword))
            queryItems.append(URLQueryItem(name: "key", value: googlePlacesKey))
            
            urlComponents?.queryItems = queryItems
            return urlComponents?.url
            
        }
    }
