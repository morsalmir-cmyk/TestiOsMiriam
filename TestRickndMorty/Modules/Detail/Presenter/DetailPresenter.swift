//
//  DetailPresenter.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 17/08/25.
//

import UIKit

class DetailPresenter {
    weak private var view: DetailViewProtocol?
    var interactor: DetailInteractorInputProtocol?
    private let router: DetailWireframeProtocol

    init(interface: DetailViewProtocol, interactor: DetailInteractorInputProtocol?, router: DetailWireframeProtocol) {
        self.view = interface
        self.interactor = interactor
        self.router = router
    }
}

extension DetailPresenter: DetailPresenterProtocol {
    
    func fetchDetailCharacters(id: Int) {
        interactor?.fetchDetailCharacters(id: id)
    }
}

extension DetailPresenter: DetailInteractorOutputProtocol {
    func dataSuccessDetailCharacter(data: CharacterDetail) {
        view?.responseDetailSucces(data: data)
    }
    
    func dataFailDetailCharacters(message: String) {
        view?.responseDetailFailure(error: message)
    }
    
}
