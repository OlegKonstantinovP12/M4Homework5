//
//  UserDefaultsService.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 18.02.2026.
//

import Foundation

protocol UserDefaultsServiceProtocol: AnyObject {
    var isLogged: Bool { get set }
    var username: String? { get set }
    var email: String? { get set }
    func clearSession()
}

final class UserDefaultsService: UserDefaultsServiceProtocol {

    private var userDefault = UserDefaults.standard
    private var isLoggedKey = "isLogged"
    private var emailKey = "email"
    private var usernameKey = "username"
    
    var isLogged: Bool {
        get { userDefault.bool(forKey: isLoggedKey) }
        set { userDefault.set(newValue, forKey: isLoggedKey) }
    }
    var username: String? {
        get { userDefault.string(forKey: usernameKey) }
        set { userDefault.set(newValue, forKey: usernameKey) }
    }
    
    var email: String? {
        get { userDefault.string(forKey: emailKey) }
        set { userDefault.set(newValue, forKey: emailKey) }
    }
    
    func clearSession() {
        isLogged = false
        username = nil
        email = nil
    }
}
