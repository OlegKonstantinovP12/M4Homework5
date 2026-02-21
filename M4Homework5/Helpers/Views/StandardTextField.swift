//
//  StandardTextField.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 19.02.2026.
//

import UIKit

final class StandardTextField: UITextField {
    init(placeholder: String) {
        super.init(frame: .zero)
        prepare(placeholder: placeholder)
    }

    private func prepare(placeholder: String) {
        let padding = UIView(frame: CGRect(x: 0, y: 0, width: 10, height: 0))
        translatesAutoresizingMaskIntoConstraints = false
        self.placeholder = placeholder
        leftView = padding
        leftViewMode = .always
        rightView = padding
        rightViewMode = .always
        borderStyle = .roundedRect
        heightAnchor.constraint(equalToConstant: 40).isActive = true
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
