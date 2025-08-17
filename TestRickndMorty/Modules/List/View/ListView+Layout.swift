//
//  ListView+Layout.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 14/08/25.
//

import UIKit

extension ListView {
    func addViews() {
        self.addSubview(labelTitleHeader)
        self.addSubview(viewContentCollection)
        viewContentCollection.addSubview(collectionistCharacters)
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            labelTitleHeader.topAnchor.constraint(equalTo: self.topAnchor),
            labelTitleHeader.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20),
            labelTitleHeader.trailingAnchor.constraint(equalTo: self.trailingAnchor),
            labelTitleHeader.heightAnchor.constraint(equalToConstant: 120),
            
            // MARK: - Collection Content
            viewContentCollection.topAnchor.constraint(equalTo: labelTitleHeader.bottomAnchor),
            viewContentCollection.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            viewContentCollection.trailingAnchor.constraint(equalTo: self.trailingAnchor),
            viewContentCollection.bottomAnchor.constraint(equalTo: self.bottomAnchor),
            
            collectionistCharacters.topAnchor.constraint(equalTo: viewContentCollection.topAnchor, constant: 10),
            collectionistCharacters.leadingAnchor.constraint(equalTo: viewContentCollection.leadingAnchor, constant: 12),
            collectionistCharacters.trailingAnchor.constraint(equalTo: viewContentCollection.trailingAnchor, constant: -12),
            collectionistCharacters.bottomAnchor.constraint(equalTo: viewContentCollection.bottomAnchor, constant: -10),
        ])
    }
}
