//
//  AuthViewPresenter.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 19.02.2026.
//

import Foundation

protocol AuthViewPresenterProtocol: AnyObject { }

class AuthViewPresenter: AuthViewPresenterProtocol {
    weak var view: AuthViewControllerProtocol?
    weak var userDefaults: UserDefaultsServiceProtocol?
    
    init(view: AuthViewControllerProtocol?, userDefaults: UserDefaultsServiceProtocol?) {
        self.view = view
        self.userDefaults = userDefaults
    }
}
