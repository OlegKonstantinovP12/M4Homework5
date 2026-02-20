//
//  LoggedViewPresenter.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 19.02.2026.
//

import Foundation

protocol LoggedViewPresenterProtocol: AnyObject { }

final class LoggedViewPresenter: LoggedViewPresenterProtocol {
    weak var view: LoggedViewControllerProtocol?
    
    init(view: LoggedViewControllerProtocol?) {
        self.view = view
    }
}
