//
//  ListInteractor.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 14/08/25.
//

import Alamofire
import UIKit


class ListInteractor: ListInteractorInputProtocol {
    weak var presenter: ListInteractorOutputProtocol?
    private let service: ListServiceProtocol

    init(service: ListServiceProtocol = ListService()) {
            self.service = service
        }

        func fetchCharacters(page: Int?) {
            service.getCharacters(page: 0) { [weak self] result in
                guard let self else { return }
                switch result {
                case .success(let data):
                    // Siempre vuelve a hilo principal antes de tocar la UI/presenter
                    DispatchQueue.main.async {
                        self.presenter?.dataSuccessCharacter(data: data)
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
                        self.presenter?.dataFailCharacters(message: message)
                    }
                }
            }
        }
    }
