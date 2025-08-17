//
//  ListViewController.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 14/08/25.
//

import UIKit

class ListViewController: UIViewController {
    
    var presenter: ListPresenterProtocol?
    
    /// Views for this controller
    let mainView = ListView()
    var listInfo: Character?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view = mainView
        mainView.collectionistCharacters.dataSource = self
        mainView.collectionistCharacters.delegate = self
        
        mainView.collectionistCharacters.register(
            CharacterCollectionViewCell.self,
            forCellWithReuseIdentifier: CharacterCollectionViewCell.NAME
        )
        //petición de servicio
        presenter?.fetchCharacters(page: 42)
    }
    
}

extension ListViewController: ListViewProtocol {
    func responseSucces(data: Character) {
        debugPrint("Response responseSucces \(data)")
        listInfo = data
        mainView.collectionistCharacters.reloadData()
        mainView.layoutIfNeeded()
    }
    
    func responseFailure(error: String) {
        debugPrint("Response responseFailure \(error)")
    }
    
}

extension ListViewController: UICollectionViewDataSource,
                              UICollectionViewDelegate,  UICollectionViewDelegateFlowLayout
{
    
    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        return listInfo?.results?.count ?? 0
    }
    
    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {
        guard
            let cell = mainView.collectionistCharacters.dequeueReusableCell(
                withReuseIdentifier: CharacterCollectionViewCell.NAME,
                for: indexPath
            ) as? CharacterCollectionViewCell
        else {
            return UICollectionViewCell()
        }
        
        let dataSource = listInfo
        cell.configurar(
            image: dataSource?.results?[indexPath.row].image ?? "",
            titulo: dataSource?.results?[indexPath.row].name ?? "",
            valor: dataSource?.results?[indexPath.row].status ?? ""
        )
        return cell
    }
    
    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {
        
        let inset: CGFloat = 12.0
        let spacing: CGFloat = 12.0
        let columns: CGFloat = 2.0
        
        let totalSpacing = (inset * 2.0) + (spacing * (columns - 1.0))
        let availableWidth =  mainView.collectionistCharacters.bounds.width - totalSpacing
        let itemWidth = floor(availableWidth / columns)
        let itemHeight: CGFloat = 250
        
        return CGSize(width: itemWidth, height: itemHeight)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let dataSource = listInfo
        presenter?.showDetailCharacter(id: dataSource?.results?[indexPath.row].id ?? 0)
    }
}
