//
//  StandardButton.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 18.02.2026.
//

import UIKit

final class StandardButton: UIButton {
    
    private var setBackgroundColor: UIColor = .clear

    init(_ title: String, bgColor: UIColor, textColor: UIColor = .black, completion: @escaping () -> Void) {
        super.init(frame: .zero)
        configure(title: title, bgColor: bgColor, textColor: textColor, completion: completion)
    }
    
    override var isHighlighted: Bool {
        didSet {
            UIView.animate(withDuration: 0.3, delay: 0.0, options: .curveEaseInOut) {
                self.backgroundColor = self.isHighlighted ? self.setBackgroundColor.withAlphaComponent(0.3) : self.setBackgroundColor
                
            }
        }
    }
    
    private func configure(title: String, bgColor: UIColor, textColor: UIColor, completion: @escaping () -> Void) {
        self.translatesAutoresizingMaskIntoConstraints = false
        self.setTitle(title, for: .normal)
        self.setBackgroundColor = bgColor
        self.backgroundColor = bgColor
        self.setTitleColor(textColor, for: .normal)
        self.layer.cornerRadius = 13
        self.clipsToBounds = true
        self.addAction(UIAction { _ in completion() }, for: .touchUpInside)
        self.heightAnchor.constraint(equalToConstant: 40).isActive = true
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}
