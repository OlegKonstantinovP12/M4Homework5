//
//  MainViewPresenter.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 18.02.2026.
//

import Foundation

protocol MainViewPresenterProtocol: AnyObject {
    func login()
    func register()
}

final class MainViewPresenter: MainViewPresenterProtocol {
    weak var view: MainViewControllerProtocol?
    weak var userDefaults: UserDefaultsServiceProtocol?
    init(view: MainViewControllerProtocol, userDefaults: UserDefaultsServiceProtocol) {
        self.view = view
        self.userDefaults = userDefaults
    }
    
    func login() {
        view?.navigate(to: Assembly.createAuthViewController())
    }
    
    func register() {
        
    }

}
