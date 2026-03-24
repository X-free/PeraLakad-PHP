//
//  KeychainManager.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/23.
//


import Security
import Foundation

// 钥匙串工具类
final class KeychainManager {
    static let shared = KeychainManager()
    private init() {}
    
    // 存储数据到钥匙串
    func set(value: String, forKey key: String) -> Bool {
        guard let valueData = value.data(using: .utf8) else {
            return false
        }
        
        // 删除已存在的相同键值对
        let query: [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: key
        ]
        
        let deleteStatus = SecItemDelete(query as CFDictionary)
        if deleteStatus != errSecSuccess && deleteStatus != errSecItemNotFound {
            return false
        }
        
        // 添加新的键值对
        let addQuery: [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: key,
            kSecValueData: valueData,
            kSecAttrAccessible: kSecAttrAccessibleAfterFirstUnlock  // 首次解锁后可访问
        ]
        
        let addStatus = SecItemAdd(addQuery as CFDictionary, nil)
        return addStatus == errSecSuccess
    }
    
    // 从钥匙串获取数据
    func getValue(forKey key: String) -> String? {
        let query: [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: key,
            kSecReturnData: kCFBooleanTrue!,
            kSecMatchLimit: kSecMatchLimitOne
        ]
        
        var dataTypeRef: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &dataTypeRef)
        
        guard status == errSecSuccess, let data = dataTypeRef as? Data else {
            return nil
        }
        
        return String(data: data, encoding: .utf8)
    }
    
    // 从钥匙串删除数据
    func deleteValue(forKey key: String) -> Bool {
        let query: [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: key
        ]
        
        let status = SecItemDelete(query as CFDictionary)
        return status == errSecSuccess || status == errSecItemNotFound
    }
}
