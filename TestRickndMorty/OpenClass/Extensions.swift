//
//  Extensions.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 17/08/25.
//

import UIKit


extension Bundle{
    static func bundleOfSelf() -> Bundle{
        return Bundle(for: ListViewController.self)
    }
    static let localTest: Bundle = {
        let myBundle = Bundle(for: ListViewController.self)
        guard let resourceBundleURL = myBundle.url(forResource: "TestRickndMorty", withExtension: "bundle"), let resourceBundle = Bundle(url: resourceBundleURL)
        else {
            return myBundle
        }
        return resourceBundle
    }()
}
