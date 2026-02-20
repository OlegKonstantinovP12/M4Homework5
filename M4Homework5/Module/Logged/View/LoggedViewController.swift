//
//  LoggedViewController.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 19.02.2026.
//

import UIKit

protocol LoggedViewControllerProtocol: AnyObject { }
class LoggedViewController: UIViewController, LoggedViewControllerProtocol {
    var presenter: LoggedViewPresenterProtocol!

    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
}
