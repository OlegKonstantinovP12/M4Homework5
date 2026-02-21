//
//  FileManagerService.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 21.02.2026.
//

import Foundation
protocol FileManagerServiceProtocol: AnyObject {
    func savePhoto(photo: Data?, photoName: String)
    func getPhoto(photoName: String) -> Data?
}

final class FileManagerService: FileManagerServiceProtocol {
    private let path = FileManager.default.urls(for: .documentDirectory, in: .allDomainsMask).first!
    
    func savePhoto(photo: Data?, photoName: String) {
        guard let photo else { return }
        let userPath = path.appending(path: "avatar")
        do {
            try FileManager.default.createDirectory(at: userPath, withIntermediateDirectories: true)
            let imageURL = userPath.appending(path: "\(photoName).jpeg")
            try photo.write(to: imageURL)
        } catch {
            print(error)
        }
    }
    
    func getPhoto(photoName: String) -> Data? {
        let imagePath = path.appending(path: "avatar").appending(path: "\(photoName).jpeg")
        do {
            let imageData = try Data(contentsOf: imagePath)
            return imageData
        } catch {
            print(error)
        }
        return nil
    }
}
