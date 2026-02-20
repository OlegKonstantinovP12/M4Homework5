//
//  AuthViewController.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 19.02.2026.
//

import UIKit

protocol AuthViewControllerProtocol: AnyObject { }
class AuthViewController: UIViewController, AuthViewControllerProtocol {
    var presenter: AuthViewPresenterProtocol!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .red
    }
    deinit {
        print("deinit")
    }
}
