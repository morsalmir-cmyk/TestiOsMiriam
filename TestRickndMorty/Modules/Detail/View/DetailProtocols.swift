//
//  DetailProtocols.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 17/08/25.
//

import Foundation

//MARK: Presenter -> Router
protocol DetailWireframeProtocol: AnyObject {
    
}

//MARK: View -> Presenter
protocol DetailPresenterProtocol: AnyObject {
    var interactor: DetailInteractorInputProtocol? { get set }
    
    func fetchDetailCharacters(id: Int)
}

//MARK: Interactor -> Presenter
protocol DetailInteractorOutputProtocol: AnyObject {
    func dataSuccessDetailCharacter(data: CharacterDetail)
    func dataFailDetailCharacters(message: String)
}

//MARK: Presenter -> Interactor
protocol DetailInteractorInputProtocol: AnyObject {
    var presenter: DetailInteractorOutputProtocol?  { get set }
    
    func fetchDetailCharacters(id: Int)

}

//MARK: Presenter -> View
protocol DetailViewProtocol: AnyObject {
    var presenter: DetailPresenterProtocol?  { get set }
    func responseDetailSucces(data: CharacterDetail)
    func responseDetailFailure(error: String)
}

// MARK: - Service
protocol DetailServiceProtocol: AnyObject {
    func getCharacterDetail(id: Int, completion: @escaping (Result<CharacterDetail, NetworkError>) -> Void)
}
