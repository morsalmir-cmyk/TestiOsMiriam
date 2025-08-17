//
//  DetailInteractor.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 17/08/25.
//

import Alamofire
import UIKit

class DetailInteractor: DetailInteractorInputProtocol {
    
    weak var presenter: DetailInteractorOutputProtocol?
    private let service: DetailServiceProtocol
    
    init(service: DetailServiceProtocol = DetailService()) {
        self.service = service
    }
    
    func fetchDetailCharacters(id: Int) {
        service.getCharacterDetail(id: id) { [weak self] result in
            guard let self else { return }
            switch result {
            case .success(let data):
                // Siempre vuelve a hilo principal antes de tocar la UI/presenter
                DispatchQueue.main.async {
                    self.presenter?.dataSuccessDetailCharacter(data: data)
                }
            case .failure(let error):
                let message: String
                switch error {
                case .noConnection:          message = "Sin conexión a internet."
                case .httpStatus(let code):  message = "Error HTTP (\(code))."
                case .decoding:              message = "Error al decodificar datos."
                case .underlying(let err):   message = err.localizedDescription
                }
                DispatchQueue.main.async {
                    self.presenter?.dataFailDetailCharacters(message: message)
                }
            }
        }
    }
}
