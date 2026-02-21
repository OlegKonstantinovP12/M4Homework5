//
//  LoggedViewController.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 19.02.2026.
//

import UIKit

protocol LoggedViewControllerProtocol: AnyObject {
    func logOut()
}

final class LoggedViewController: UIViewController {
    var presenter: LoggedViewPresenterProtocol!
    
    private lazy var logOutButton = StandardButton("Выйти", bgColor: .blue, textColor: .white) {[weak self] in
        guard let self else { return }
        self.presenter.logOut()
    }
    
    private lazy var rootStack: UIStackView = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.axis = .vertical
        $0.distribution = .fill
        $0.alignment = .center
        return $0
    }(UIStackView())
    
    private lazy var imageView: UIImageView = {
        $0.contentMode = .scaleAspectFit
        $0.clipsToBounds = true
        $0.backgroundColor = .gray
        $0.layer.cornerRadius = 40
        return $0
    }(UIImageView())
    
    private lazy var openImagePickerButton: UIButton = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.setTitle("Правка", for: .normal)
        $0.setTitleColor(.black, for: .normal)
        $0.backgroundColor = .clear
        return $0
    }(UIButton(primaryAction: UIAction(handler: {[weak self] _ in
        guard let self else { return }
        self.present(self.imagePicker, animated: true)
    })))
    
    private lazy var imagePicker: UIImagePickerController = {
        $0.sourceType = .photoLibrary
        $0.allowsEditing = true
        $0.delegate = self
        return $0
    }(UIImagePickerController())
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
    }
}

//MARK: - LoggedViewControllerProtocol
extension LoggedViewController: LoggedViewControllerProtocol {
    func logOut() {
        guard let windowScene = view.window?.windowScene,
              let window = windowScene.windows.first
        else { return }
        window.rootViewController = Assembly.createInitialView()
        UIView.transition(with: window, duration: 0.3, options: .transitionFlipFromLeft,animations: nil)
    }
}
//MARK: - UIImagePickerControllerDelegate, UINavigationControllerDelegate
extension LoggedViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let image = info[.editedImage] as? UIImage {
            self.imageView.image = image
            let imageData = image.jpegData(compressionQuality: 0.3)
            presenter.savePhoto(photo: imageData)
        }
        dismiss(animated: true)
    }
}
//MARK: - Private methods
extension LoggedViewController {
    private func setupUI() {
        view.backgroundColor = .white
        view.addSubview(rootStack)
        rootStack.addArrangedSubview(imageView)
        rootStack.addArrangedSubview(openImagePickerButton)
        if let imageData = presenter.getPhoto() {
            imageView.image = UIImage(data: imageData)
        }
        view.addSubview(logOutButton)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            rootStack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            rootStack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            imageView.heightAnchor.constraint(equalToConstant: 80),
            imageView.widthAnchor.constraint(equalToConstant: 80),
            logOutButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            logOutButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40),
            logOutButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
        ])
    }
}

