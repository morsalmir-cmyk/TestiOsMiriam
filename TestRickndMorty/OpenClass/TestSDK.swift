//
//  TestSDK.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 14/08/25.
//

import UIKit

public class TestSDK {
    
    public static let bundle = Bundle(for: TestSDK.self)
    public var enveloment: TestEnvironment = .Development
    public static let shared = TestSDK()
    
    public static func starTraderGafete(enviroment: TestEnvironment) -> UIViewController {

        TestSDK.shared.enveloment       = enviroment
        TestEndpoints.baseURL           = enviroment.getBaseURL()
    
        return ListRouter.createModule()
    }
    
}
