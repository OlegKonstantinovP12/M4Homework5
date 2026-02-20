//
//  UserDefaultsService.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 18.02.2026.
//

import Foundation

protocol UserDefaultsServiceProtocol: AnyObject {
    var isLogged: Bool { get set }
}

final class UserDefaultsService: UserDefaultsServiceProtocol {

    
    private var userDefault = UserDefaults.standard
    private var isLoggedKey = "isLogged"
    var isLogged: Bool  {
        get {
            userDefault.bool(forKey: isLoggedKey)
        }
        set {
            userDefault.set(newValue, forKey: isLoggedKey)
        }
    }

    
}
