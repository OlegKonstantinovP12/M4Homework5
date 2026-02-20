//
//  Assembly.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 18.02.2026.
//

import UIKit


final class Assembly {
    private static let access = UserDefaultsService()
    
    static func createInitialView() -> UIViewController {

        if access.isLogged {
            return createLoggedViewController()
        } else {
            return createMainViewController()
        }
    }
    static func createMainViewController() -> UIViewController {
        let mainVC = MainViewController()
        let presenter = MainViewPresenter(view: mainVC, userDefaults: access)
        mainVC.presenter = presenter
        
        return mainVC
    }
    
    static func createAuthViewController() -> UIViewController {
        let authVC = AuthViewController()
        let presenter = AuthViewPresenter(view: authVC, userDefaults: access)
        authVC.presenter = presenter
        
        return authVC
    }
    
    static func createLoggedViewController() -> UIViewController {
        let loggedVC = LoggedViewController()
        let presenter = LoggedViewPresenter(view: loggedVC)
        loggedVC.presenter = presenter
        
        return loggedVC
    }
}

