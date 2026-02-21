//
//  LoggedViewPresenter.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 19.02.2026.
//

import Foundation

protocol LoggedViewPresenterProtocol: AnyObject {
    func savePhoto(photo: Data?)
    func getPhoto() -> Data?
    func logOut()
}

final class LoggedViewPresenter: LoggedViewPresenterProtocol {
    weak var view: LoggedViewControllerProtocol?
    
    private let userDefaults: UserDefaultsServiceProtocol
    private let storage: FileManagerServiceProtocol
    
    init(view: LoggedViewControllerProtocol?, userDefaults: UserDefaultsServiceProtocol, storage: FileManagerServiceProtocol) {
        self.view = view
        self.userDefaults = userDefaults
        self.storage = storage
    }
    
    func savePhoto(photo: Data?) {
        storage.savePhoto(photo: photo, photoName: "avatar")
    }
    
    func getPhoto() -> Data? {
        return storage.getPhoto(photoName: "avatar")
    }
    
    func logOut() {
        userDefaults.clearSession()
        view?.logOut()
    }
}
