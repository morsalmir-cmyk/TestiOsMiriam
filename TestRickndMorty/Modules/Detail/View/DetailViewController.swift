//
//  DetailViewController.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 17/08/25.
//

import UIKit
import SDWebImageWebPCoder

class DetailViewController: UIViewController {

    var presenter: DetailPresenterProtocol?

    /// Views for this controller
    let mainView = DetailView()
    var detailCharacter: CharacterDetail?
    var id: Int = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        view = mainView
        //petición de servicio
        mainView.buttonBack.addTarget(self, action: #selector(tapNavigationBarBackButton), for: .touchUpInside)
        presenter?.fetchDetailCharacters(id: id)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
    }
    
    @objc func tapNavigationBarBackButton(_ sender: UIButton) {

        navigationController?.popViewController(animated: true)
    }

}

extension DetailViewController: DetailViewProtocol {
    func responseDetailSucces(data: CharacterDetail) {
        debugPrint("Response responseSucces \(data)")
        detailCharacter = data
        mainView.labelStatus.text = "\(data.status ?? "")"
        
        switch detailCharacter?.status?.lowercased() {
        case "alive":
            mainView.labelStatus.layer.borderColor = #colorLiteral(red: 0.4666666687, green: 0.7647058964, blue: 0.2666666806, alpha: 1)
        case "dead":
            mainView.labelStatus.layer.borderColor  = #colorLiteral(red: 1, green: 0.1491003036, blue: 0, alpha: 1)
        case "unknown":
            mainView.labelStatus.layer.borderColor  = #colorLiteral(red: 0.9686274529, green: 0.78039217, blue: 0.3450980484, alpha: 1)
        default:
            mainView.labelStatus.layer.borderColor  = #colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 1)
        }
        
        mainView.labelNameCharacter.text = "\(data.name ?? "")"
        if let imagenString = detailCharacter?.image, let url = URL(string: imagenString),
            UIApplication.shared.canOpenURL(url)
        {

            mainView.imageCharacter.sd_setImage(
                with: url,
                placeholderImage: UIImage(
                    named: "userDefault",
                    in: .localTest,
                    with: nil
                )
            )

        }
        mainView.labelValueLocation.text = "\(data.location?.name ?? "")"
        mainView.labelValueSpecies.text = "\(data.species ?? "")"
        mainView.labelValueGender.text = "\(data.gender ?? "")"
        mainView.labelValueNumberEpisode.text = "\(data.episode?.count ?? 0)"
        mainView.layoutIfNeeded()
    }

    func responseDetailFailure(error: String) {
        debugPrint("Response responseFailure \(error)")
    }

}
