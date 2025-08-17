//
//  DetailModel.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 17/08/25.
//

import UIKit
import Foundation

struct CharacterDetail: Codable {
    let id: Int?
    let name: String?
    let status: String?
    let species: String?
    let type: String?
    let gender: String?
    let image: String?
    let origin: OriginDetail?
    let location: LocationDetail?
    var episode: [String]?
}

struct OriginDetail: Codable {
    let name: String
    let url: String
}

struct LocationDetail: Codable {
    let name: String
    let url: String
}

