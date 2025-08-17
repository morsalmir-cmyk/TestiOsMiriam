//
//  DetailServices.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 17/08/25.
//
import Alamofire

final class DetailService: DetailServiceProtocol {
    
    func getCharacterDetail(id: Int,
                            completion: @escaping (Result<CharacterDetail, NetworkError>) -> Void) {
        
        
        if !(NetworkReachabilityManager()?.isReachable ?? false) {
            completion(.failure(.noConnection))
            return
        }
        
        let url = "\(TestEndpoints.getCharacter)/\(id)"
        debugPrint("URL GetCharacter: \(url)")
        AF.request(url, method: .get, headers: [.accept("application/json")])
            .validate(statusCode: 200..<300)
            .responseDecodable(of: CharacterDetail.self) { response in
                switch response.result {
                case .success(let detail):
                    completion(.success(detail))
                case .failure(let afError):
                    if let code = response.response?.statusCode,
                       !(200..<300).contains(code) {
                        completion(.failure(.httpStatus(code)))
                        return
                    }
                    if case .responseSerializationFailed(let reason) = afError,
                       case .decodingFailed(let underlying) = reason {
                        completion(.failure(.decoding(underlying)))
                        return
                    }
                    completion(.failure(.underlying(afError)))
                }
            }
    }
}
