//
//  Untitled.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 14/08/25.
//

import UIKit

class GenericPresenter {
    weak private var view: GenericViewProtocol?
    var interactor: GenericInteractorInputProtocol?
    private let router: GenericWireframeProtocol

    init(interface: GenericViewProtocol, interactor: GenericInteractorInputProtocol?, router: GenericWireframeProtocol) {
        self.view = interface
        self.interactor = interactor
        self.router = router
    }
}

extension GenericPresenter: GenericPresenterProtocol {
    
}

extension GenericPresenter: GenericInteractorOutputProtocol {
    
}
