//
//  GenericView.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 14/08/25.
//

import UIKit
import TestRickndMorty

class GenericView: UIView {
    // MARK: Child views
    let buttonList: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.backgroundColor = .purple
        button.setTitleColor(.white, for: .normal)
        button.setTitle("Show View", for: .normal)
        return button
    }()
    
    // MARK: Initializers
    init() {
        super.init(frame: .zero)
        //self.backgroundColor = .cyan
        addViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}
