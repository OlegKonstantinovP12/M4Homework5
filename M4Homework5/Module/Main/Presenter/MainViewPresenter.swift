//
//  MainViewPresenter.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 18.02.2026.
//

import Foundation

protocol MainViewPresenterProtocol: AnyObject {
    var name: String { get set }
    var email: String { get set }
    var password: String { get set }
    func login()
    func register()
}

final class MainViewPresenter: MainViewPresenterProtocol {
    var name: String = ""
    
    var email: String = ""
    
    var password: String =  ""
    
    weak var view: MainViewControllerProtocol?
    let userDefaults: UserDefaultsServiceProtocol
    let keychain: KeyChainServiceProtocol
    init(view: MainViewControllerProtocol, userDefaults: UserDefaultsServiceProtocol, keychain: KeyChainServiceProtocol) {
        self.view = view
        self.userDefaults = userDefaults
        self.keychain = keychain
    }
    
    func login() {
        view?.navigate(to: Assembly.createAuthViewController())
    }
    
    func register() {
        
        if !name.isEmpty && !email.isEmpty && !password.isEmpty {
            guard let password = password.data(using: .utf8) else { return }
            do {
                try keychain.save(password: password, account: email)
            } catch {
                print(error)
            }
            userDefaults.email = email
            userDefaults.username = name
            userDefaults.isLogged = true
            view?.login()
        }
    }
}
