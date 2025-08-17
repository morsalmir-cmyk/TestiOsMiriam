//
//  ListRouter.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 14/08/25.
//

import UIKit

class ListRouter: ListWireframeProtocol {
    weak var viewController: UIViewController?

    static func createModule() -> ListViewController {
        let view = ListViewController()
        let interactor = ListInteractor()
        let router = ListRouter()
        let presenter = ListPresenter(interface: view, interactor: interactor, router: router)

        view.presenter = presenter
        interactor.presenter = presenter
        router.viewController = view

        return view
    }
    
    func  showDetailCharacter(id: Int) {
        
        guard let navigation = viewController?.navigationController else { return }
        let viewController = DetailRouter.createModule()
        viewController.id = id
        navigation.pushViewController(viewController, animated: true)
        
    }
}
