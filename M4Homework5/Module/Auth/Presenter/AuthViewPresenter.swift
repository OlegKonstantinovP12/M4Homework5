//
//  AuthViewPresenter.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 19.02.2026.
//

import Foundation

protocol AuthViewPresenterProtocol: AnyObject {
    var email: String { get set }
    var password: String { get set }
    func login(account: String)
}

final class AuthViewPresenter: AuthViewPresenterProtocol {
    var password: String = ""
    var email: String = ""
    weak var view: AuthViewControllerProtocol?
    
    private let userDefaults: UserDefaultsServiceProtocol
    private let keychain: KeyChainServiceProtocol
    
    init(view: AuthViewControllerProtocol?, userDefaults: UserDefaultsServiceProtocol, keychain: KeyChainServiceProtocol) {
        self.view = view
        self.userDefaults = userDefaults
        self.keychain = keychain
    }
    
    func login(account: String) {
        if comparePassword(account: account) {
            userDefaults.email = email
            userDefaults.isLogged = true
            view?.login()
        } else {
            view?.alert()
        }
    }
    
    func comparePassword(account: String) -> Bool {
        do {
            let data = try keychain.read(account: account)
            let password = String(decoding: data ?? Data(), as: UTF8.self)
            return self.password == password
        } catch {
            print(error)
        }
        return false
    }
}
