//
//  AppConfigModel.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/27.
//


import Foundation

// 主模型类
class AppConfigModel: BaseModel {
    var candlelight: Int?
    var dared: String?
    var tipped: FacebookConfigModel?
    
}

// Facebook配置模型类
class FacebookConfigModel: BaseModel {
    var thief: String?      // cFBundleURLScheme
    var flower: String?     // facebookAppID
    var brain: String?      // facebookDisplayName
    var raging: String?     // facebookClientToke
}
