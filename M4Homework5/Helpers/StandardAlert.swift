//
//  StandardAlert.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 21.02.2026.
//

import UIKit


class StandardAlert {
    static func alert(title: String, message: String, buttonTitle: String = "Ok") -> UIAlertController {
            let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
            let okAction = UIAlertAction(title: buttonTitle, style: .default)
            alert.addAction(okAction)
        return alert
    }
}
