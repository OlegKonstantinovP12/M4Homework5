//
//  StandardButton.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 18.02.2026.
//

import UIKit

final class StandardButton: UIButton {
    
    private var setBackgroundColor: UIColor = .clear
    ///Filled background button
    init(_ title: String, bgColor: UIColor = .blue, textColor: UIColor = .black, completion: @escaping () -> Void) {
        super.init(frame: .zero)
        filled(title: title, bgColor: bgColor, textColor: textColor, completion: completion)
    }
    ///Bordered button
    init (_ title: String, lineWidth: CGFloat = 2, lineColor: CGColor, textColor: UIColor = .black, completion: @escaping () -> Void) {
        super.init(frame: .zero)
        bordered(title: title, lineWidth: lineWidth, lineColor: lineColor, textColor: textColor, completion: completion)
    }
    
    override var isHighlighted: Bool {
        didSet {
            UIView.animate(withDuration: 0.3, delay: 0.0, options: .curveEaseInOut) {
                self.backgroundColor = self.isHighlighted ? self.setBackgroundColor.withAlphaComponent(0.3) : self.setBackgroundColor
            }
        }
    }
    
    private func filled(title: String, bgColor: UIColor, textColor: UIColor, completion: @escaping () -> Void) {
        translatesAutoresizingMaskIntoConstraints = false
        setTitle(title, for: .normal)
        self.setBackgroundColor = bgColor
        backgroundColor = bgColor
        setTitleColor(textColor, for: .normal)
        layer.cornerRadius = 13
        clipsToBounds = true
        addAction(UIAction { _ in completion() }, for: .touchUpInside)
        heightAnchor.constraint(equalToConstant: 40).isActive = true
    }
    
    private func bordered(title: String, lineWidth: CGFloat, lineColor: CGColor, textColor: UIColor, completion: @escaping () -> Void) {
        translatesAutoresizingMaskIntoConstraints = false
        setTitle(title, for: .normal)
        layer.borderWidth = lineWidth
        layer.borderColor = lineColor
        backgroundColor = .clear
        setTitleColor(textColor, for: .normal)
        layer.cornerRadius = 13
        clipsToBounds = true
        addAction(UIAction(handler: { _ in completion() }), for: .touchUpInside)
        heightAnchor.constraint(equalToConstant: 40).isActive = true
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
