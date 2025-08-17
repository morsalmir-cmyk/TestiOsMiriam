//
//  Services.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 15/08/25.
//

import Alamofire

enum NetworkError: Error {
    case noConnection
    case httpStatus(Int)
    case decoding(Error)
    case underlying(Error)
}

final class ListService: ListServiceProtocol {
    

    func getCharacters(page: Int?, completion: @escaping (Result<Character, NetworkError>) -> Void) {
        // 1) Validación de red
        if !(NetworkReachabilityManager()?.isReachable ?? false) {
            completion(.failure(.noConnection))
            return
        }

        let url = TestEndpoints.getCharacter
        debugPrint("URL GetCharacter: \(url)")
        var params: Parameters = [:]
        if let page { params["page"] = page }

        AF.request(url, method: .get, parameters: params, encoding: URLEncoding.default,
                   headers: [.accept("application/json")])
            .validate(statusCode: 200..<300)
            .responseDecodable(of: Character.self) { response in
                switch response.result {
                case .success(let model):
                    completion(.success(model))
                case .failure(let afError):
                    if let code = response.response?.statusCode {
                        completion(.failure(.httpStatus(code)))
                    } else if case .responseSerializationFailed(let reason) = afError,
                              case .decodingFailed(let underlying) = reason {
                        completion(.failure(.decoding(underlying)))
                    } else {
                        completion(.failure(.underlying(afError)))
                    }
                }
            }
    }
}
