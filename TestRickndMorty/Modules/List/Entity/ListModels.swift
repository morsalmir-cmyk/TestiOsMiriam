//
//  Untitled.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 15/08/25.
//

import UIKit
import Foundation

enum CharacterStatus {
    case alive
    case dead
    case unknown

    var color: UIColor {
        switch self {
            case .alive:   return UIColor.systemGreen
            case .dead:    return UIColor.systemRed
            case .unknown: return UIColor.systemYellow
        }
    }
}

struct Character: Codable {
    let info: Info?
    let results: [Results]?
    let url: String?
    let create: String?
}

struct Info: Codable {
    let count: Int?
    let pages: Int?
    let next: String?
    let prev: String?
}

struct Results: Codable {
    let id: Int?
    let name: String?
    let status: String?
    let species: String?
    let type: String?
    let gender: String?
    let origin: Origin?
    let location: Location?
    let image: String?
    let episode: [String]?

}

struct Origin: Codable {
    let name: String?
    let url: String?
}

struct Location: Codable {
    let name: String?
    let url: String?
}
