//
//  ListProtocols.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 14/08/25.
//

import Foundation

//MARK: Presenter -> Router
protocol ListWireframeProtocol: AnyObject {
    func showDetailCharacter(id: Int)
}

//MARK: View -> Presenter
protocol ListPresenterProtocol: AnyObject {
    var interactor: ListInteractorInputProtocol? { get set }
    
    func fetchCharacters(page: Int?)
    func showDetailCharacter(id: Int)
}

//MARK: Interactor -> Presenter
protocol ListInteractorOutputProtocol: AnyObject {
    func dataSuccessCharacter(data: Character)
    func dataFailCharacters(message: String)
}

//MARK: Presenter -> Interactor
protocol ListInteractorInputProtocol: AnyObject {
    var presenter: ListInteractorOutputProtocol?  { get set }
    
    func fetchCharacters(page: Int?)

}

//MARK: Presenter -> View
protocol ListViewProtocol: AnyObject {
    var presenter: ListPresenterProtocol?  { get set }
    func responseSucces(data: Character)
    func responseFailure(error: String)
}

// MARK: - Service
protocol ListServiceProtocol: AnyObject {
    func getCharacters(page: Int?, completion: @escaping (Result<Character, NetworkError>) -> Void)
}
