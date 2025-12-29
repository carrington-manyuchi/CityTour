//
//  PlaceModel.swift
//  CityTour
//
//  Created by Manyuchi, Carrington C on 2025/12/29.
//

import Foundation

struct PlaceModel: Codable {
    let id: String
    let name: String
    let photoURL: String
    let rating: Double
    let address: String
}
