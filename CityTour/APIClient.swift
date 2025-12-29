//
//  APIClient.swift
//  CityTour
//
//  Created by Manyuchi, Carrington C on 2025/12/29.
//

import Foundation

class APIClient {
    private let baseURL = "https://maps.googleapis.com/maps/api/place/nearbysearch/json"
    private let googlePlacesKey = "AIzaSyAf1Ww2gV2IPX-k6qXgKMstFNDXOG_BWUw"
    
    private func createURL(latitude: Double, longitude: Double, keyword: String) -> URL? {
        var urlComponents = URLComponents(string: baseURL)
        var queryItems: [URLQueryItem] = []
        
        queryItems.append(URLQueryItem(name: "location", value: "\(latitude),\(longitude)"))
        queryItems.append(URLQueryItem(name: "rankby", value: "distance"))
        queryItems.append(URLQueryItem(name: "keyword", value: keyword))
        queryItems.append(URLQueryItem(name: "key", value: googlePlacesKey))
        
        urlComponents?.queryItems = queryItems
        return urlComponents?.url
        
    }
}
