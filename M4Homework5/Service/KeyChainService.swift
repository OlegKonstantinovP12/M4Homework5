//
//  KeyChainService.swift
//  M4Homework5
//
//  Created by Oleg Konstantinov on 20.02.2026.
//

import Foundation
import Security

enum KeyChainError: Error {
    case duplicateItem
    case unknown(status: OSStatus)
}

protocol KeyChainServiceProtocol: AnyObject {
    func save(password: Data, account: String) throws
    func read(account: String) throws -> Data?
}

final class KeyChainService: KeyChainServiceProtocol {
    func save(password: Data, account: String) throws {
        let query: [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: account,
            kSecValueData: password,
            kSecAttrAccessible: kSecAttrAccessibleAfterFirstUnlock
        ]
        
        let status = SecItemAdd(query as CFDictionary, nil)
        guard status != errSecDuplicateItem else {
            throw KeyChainError.duplicateItem
        }
        guard status == errSecSuccess else {
            throw KeyChainError.unknown(status: status)
        }
    }
    
    func read(account: String) throws -> Data? {
        let query: [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: account,
            kSecReturnData : kCFBooleanTrue as Any
        ]
        var result: AnyObject?
        
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        
        
        guard status == errSecSuccess else {
            throw KeyChainError.unknown(status: status)
        }
        return result as? Data
    }
}
