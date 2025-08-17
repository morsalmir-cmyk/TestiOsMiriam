//
//  GenericProtocols.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 14/08/25.
//

import Foundation

//MARK: Presenter -> Router
protocol GenericWireframeProtocol: AnyObject {
    
}

//MARK: View -> Presenter
protocol GenericPresenterProtocol: AnyObject {
    var interactor: GenericInteractorInputProtocol? { get set }
}

//MARK: Interactor -> Presenter
protocol GenericInteractorOutputProtocol: AnyObject {
    
}

//MARK: Presenter -> Interactor
protocol GenericInteractorInputProtocol: AnyObject {
    var presenter: GenericInteractorOutputProtocol?  { get set }
}

//MARK: Presenter -> View
protocol GenericViewProtocol: AnyObject {
    var presenter: GenericPresenterProtocol?  { get set }
}
