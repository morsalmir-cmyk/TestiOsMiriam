//
//  TestEnvironment.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 14/08/25.
//

import UIKit

public enum TestEnvironment: String {
    
    case Development = "dev"
    case Qa = "qa"
    case Release = "prod"
    case preDev = "beta"
    
    func getBaseURL() -> String {
        switch self {
            case .Development: return "https://rickandmortyapi.com/api"
            case .Qa: return "https://rickandmortyapi.com/api"
            case .Release: return "https://rickandmortyapi.com/api"
            case .preDev:       return "https://rickandmortyapi.com/api"
        }
    }
}

class TestEndpoints {
    static var baseURL = ""
    static let getCharacter      = TestEndpoints.baseURL+"/character"

}
