//
//  UserManager.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/23.
//

import Foundation

/// 本地保存的key
let KMobile = "k_mobile"
let KUserId = "k_userId"

class UserManager {
    static let shared = UserManager()
    
    var mobile: String = ""
    var userId: String = ""
    
    private init() {
        mobile = UserDefaults.standard.string(forKey: KMobile) ?? ""
        userId = UserDefaults.standard.string(forKey: KUserId) ?? ""
    }
    
    static func isLogin() -> Bool {
        return !isEmptyStr(UserDefaults.standard.string(forKey: KUserId))
    }
    
    func saveUserInfo(userInfo: UserInfoModel) {
        mobile = userInfo.unbelievable ?? ""
        userId = userInfo.victims ?? ""
        UserDefaults.standard.set(userInfo.victims, forKey: KUserId)
        UserDefaults.standard.set(userInfo.unbelievable, forKey: KMobile)
        UserDefaults.standard.synchronize()
    }
    
    func clearUserInfo() {
        userId = ""
        UserDefaults.standard.set("", forKey: KUserId)
        UserDefaults.standard.synchronize()
    }
}
