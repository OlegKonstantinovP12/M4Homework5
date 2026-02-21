//
//  AuthViewController.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 19.02.2026.
//

import UIKit

protocol AuthViewControllerProtocol: AnyObject {
    func login()
    func alert()
}

final class AuthViewController: UIViewController {
    var presenter: AuthViewPresenterProtocol!
    
    private lazy var emailTextField = StandardTextField(placeholder: "Введите вашу почту...")
    private lazy var passwordTextField = StandardTextField(placeholder: "Введите пароль...")
    private lazy var loginButton = StandardButton("Войти", bgColor: .blue, textColor: .white) { [weak self] in
        guard let self else { return }
        passwordTextField.resignFirstResponder()
        self.presenter.login(account: presenter.email)
    }
    
    private lazy var rootStackView: UIStackView = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.axis = .vertical
        $0.spacing = 5
        $0.alignment = .fill
        $0.distribution = .fill
        return $0
    }(UIStackView())
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupDelegate()
        setupConstraints()
    }
}
//MARK: - AuthViewControllerProtocol
extension AuthViewController: AuthViewControllerProtocol {
    func login() {
        guard let windowScene = view.window?.windowScene,
              let window = windowScene.windows.first
        else { return }
        window.rootViewController = Assembly.createInitialView()
        UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve,animations: nil)
    }
    
    func alert() {
        let alert = StandardAlert.alert(title: "Ошибка", message: "Неверно введен логин/пароль")
        present(alert, animated: true)
    }
}
//MARK: - Private methods
extension AuthViewController {
    private func setupDelegate() {
        self.emailTextField.delegate = self
        self.passwordTextField.delegate = self
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        view.addSubview(rootStackView)
        
        rootStackView.addArrangedSubview(emailTextField)
        rootStackView.addArrangedSubview(passwordTextField)
        rootStackView.addArrangedSubview(loginButton)
        
        self.emailTextField.keyboardType = .emailAddress
        self.passwordTextField.isSecureTextEntry = true
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            rootStackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            rootStackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            rootStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 50),
            rootStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -50),
        ])
    }
}
//MARK: - UITextFieldDelegate
extension AuthViewController: UITextFieldDelegate {

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if let text = textField.text {
            switch textField {
            case emailTextField:
                presenter.email = text
                passwordTextField.becomeFirstResponder()
            default:
                presenter.password = text
                textField.resignFirstResponder()
            }
        }
        return true
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        if let text = textField.text {
            switch textField {
            case emailTextField:
                presenter.email = text
            default:
                presenter.password = text
            }
        }
    }
}


