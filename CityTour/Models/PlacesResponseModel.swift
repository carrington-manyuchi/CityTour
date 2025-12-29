//
//  PlacesResponseModel.swift
//  CityTour
//
//  Created by Manyuchi, Carrington C on 2025/12/29.
//

import Foundation

struct PlacesResponseModel: Codable {
    let results : [PlaceDetailResponseModel]
}

struct PlaceDetailResponseModel: Codable {
    let placeId: String
    let name: String
    let rating: Double
    let vicinity: String
    let photos: [PhotoInfo]?
    
    enum codingKeys: String, CodingKey {
        case placeId = "place_id"
        case name
        case rating
        case vicinity
        case photos
    }
}

struct PhotoInfo: Codable {
    let photoReference: String
    
    enum CodingKeys: String, CodingKey {
        case photoReference = "photo_reference"
    }
}
