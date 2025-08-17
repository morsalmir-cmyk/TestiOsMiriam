//
//  ListPresenter.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 14/08/25.
//

import UIKit

class ListPresenter {
    weak private var view: ListViewProtocol?
    var interactor: ListInteractorInputProtocol?
    private let router: ListWireframeProtocol

    init(interface: ListViewProtocol, interactor: ListInteractorInputProtocol?, router: ListWireframeProtocol) {
        self.view = interface
        self.interactor = interactor
        self.router = router
    }
}

extension ListPresenter: ListPresenterProtocol {
    func showDetailCharacter(id: Int) {
        router.showDetailCharacter(id: id)
    }
    
    func fetchCharacters(page: Int?) {
        interactor?.fetchCharacters(page: page)
    }
}

extension ListPresenter: ListInteractorOutputProtocol {
    func dataSuccessCharacter(data: Character) {
        view?.responseSucces(data: data)
    }
    
    func dataFailCharacters(message: String) {
        view?.responseFailure(error: message)
    }
    
}
