//
//  GenericView+Layout.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 14/08/25.
//

import UIKit

extension GenericView {
    func addViews() {
        self.addSubview(buttonList)
        
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            buttonList.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            buttonList.centerYAnchor.constraint(equalTo: self.centerYAnchor),
            buttonList.heightAnchor.constraint(equalToConstant: 50),
            buttonList.widthAnchor.constraint(equalToConstant: 200)
            
        ])
    }
}
