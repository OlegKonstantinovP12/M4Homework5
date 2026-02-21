//
//  Assembly.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 18.02.2026.
//

import UIKit


final class Assembly {
    private static let userDefaults = UserDefaultsService()
    private static let keychain = KeyChainService()
    private static let storage = FileManagerService()
    
    static func createInitialView() -> UIViewController {
        if userDefaults.isLogged {
            return UINavigationController(rootViewController: createLoggedViewController())
        } else {
            return UINavigationController(rootViewController: createMainViewController())
        }
    }
    
    static func createMainViewController() -> UIViewController {
        let mainVC = MainViewController()
        let presenter = MainViewPresenter(view: mainVC, userDefaults: userDefaults, keychain: keychain)
        mainVC.presenter = presenter
        
        return mainVC
    }
    
    static func createAuthViewController() -> UIViewController {
        let authVC = AuthViewController()
        let presenter = AuthViewPresenter(view: authVC, userDefaults: userDefaults, keychain: keychain)
        authVC.presenter = presenter
        
        return authVC
    }
    
    static func createLoggedViewController() -> UIViewController {
        let loggedVC = LoggedViewController()
        let presenter = LoggedViewPresenter(view: loggedVC, userDefaults: userDefaults, storage: storage)
        loggedVC.presenter = presenter
        
        return loggedVC
    }
}

