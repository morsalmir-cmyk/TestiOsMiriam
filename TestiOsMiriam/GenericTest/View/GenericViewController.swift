//
//  GenericViewController.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 14/08/25.
//

import UIKit
import TestRickndMorty

class GenericViewController: UIViewController {
    var presenter: GenericPresenterProtocol?
    
    /// Views for this controller
    let mainView = GenericView()

    override func viewDidLoad() {
        super.viewDidLoad()
        view = mainView
        mainView.buttonList.addTarget(self, action: #selector(buttonShowView), for: .touchUpInside)

    }
    
    @objc func buttonShowView() {
        debugPrint("Present view")
        let instanciaList = TestSDK.starTraderGafete(enviroment: .Development)
        let nav = UINavigationController(rootViewController: instanciaList)
        nav.modalPresentationStyle = UIModalPresentationStyle.fullScreen
        self.present(nav, animated: true)
    }

}

extension GenericViewController: GenericViewProtocol {
    
}
