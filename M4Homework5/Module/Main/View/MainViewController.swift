//
//  MainViewController.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 18.02.2026.
//

import UIKit

protocol MainViewControllerProtocol: AnyObject {
    func navigate(to view: UIViewController)
    func login()
    func checkTextField() -> Bool
}

final class MainViewController: UIViewController {
    
    var presenter: MainViewPresenterProtocol!
    private lazy var loginButton = StandardButton("Войти", lineWidth: 2, lineColor: CGColor(red: 0, green: 0, blue: 0, alpha: 1), textColor: .black) {[weak self] in
        guard let self else { return }
        self.presenter.login()
    }
    
    private lazy var registButton = StandardButton("Регистрация", bgColor: .yellow) {[weak self] in
        guard let self else { return }
        passwordTextField.resignFirstResponder()
        if checkTextField() {
            self.presenter.register()
        }
        
    }
    
    private lazy var nameTextField = StandardTextField(placeholder: "Введите ваше имя...")
    private lazy var emailTextField = StandardTextField(placeholder: "Введите вашу почту...")
    private lazy var passwordTextField = StandardTextField(placeholder: "Введите пароль...")
    private lazy var success: UILabel = {
        $0.text = "Учетная запись зарегистрирована"
        return $0
    }(UILabel())
    
    private lazy var rootStackView: UIStackView = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.axis = .vertical
        $0.spacing = 5
        $0.alignment = .fill
        $0.distribution = .fill
        return $0
    }(UIStackView())
    
    private lazy var buttonStack: UIStackView = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.axis = .vertical
        $0.spacing = 5
        $0.alignment = .fill
        $0.distribution = .fillProportionally
        return $0
    }(UIStackView())
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupDelegate()
        setupUI()
        setupConstraints()
        print(FileManager.default.urls(for: .documentDirectory, in: .allDomainsMask).first!)
    }
}
//MARK: - MainViewControllerProtocol
extension MainViewController: MainViewControllerProtocol {
    func navigate(to view: UIViewController) {
        navigationController?.pushViewController(view, animated: true)
    }
    
    func login() {
        guard let windowScene = view.window?.windowScene,
              let window = windowScene.windows.first
        else { return }
        window.rootViewController = Assembly.createInitialView()
        UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve,animations: nil)
    }
    
    func checkTextField() -> Bool {
        if nameTextField.text == "" || emailTextField.text == "" || passwordTextField.text == "" {
            let alert = StandardAlert.alert(title: "Ошибка", message: "Заполните, пожалуйста, все поля")
            present(alert, animated: true)
            return false
        }
        return true
    }
}
//MARK: - Private methods
extension MainViewController {
    private func setupDelegate() {
        self.nameTextField.delegate = self
        self.emailTextField.delegate = self
        self.passwordTextField.delegate = self
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        view.addSubview(rootStackView)
        
        rootStackView.addArrangedSubview(nameTextField)
        rootStackView.addArrangedSubview(emailTextField)
        rootStackView.addArrangedSubview(passwordTextField)
        rootStackView.addArrangedSubview(buttonStack)
        buttonStack.addArrangedSubview(registButton)
        buttonStack.addArrangedSubview(loginButton)
        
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
extension MainViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if let text = textField.text {
            switch textField {
            case nameTextField:
                presenter.name = text
                emailTextField.becomeFirstResponder()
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
            case nameTextField:
                presenter.name = text
            case emailTextField:
                presenter.email = text
            default:
                presenter.password = text
            }
        }
    }
}
