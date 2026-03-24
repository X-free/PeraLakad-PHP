//
//  IDFAPermissionManager.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/27.
//


import UIKit
import AppTrackingTransparency
import AdSupport

class IDFAPermissionManager {
    static let shared = IDFAPermissionManager()
    private init() {}
    
    /// 申请IDFA权限
    /// - Parameter completion: 权限申请结果回调（是否授权）
    func requestIDFAPermission(completion: @escaping (Bool) -> Void) {
        // 检查系统版本（iOS 14+ 才需要申请权限）
        if #available(iOS 14, *) {
            // 申请跟踪权限
            ATTrackingManager.requestTrackingAuthorization { status in
                DispatchQueue.main.async {
                    switch status {
                    case .authorized:
                        // 用户允许跟踪，可获取IDFA
                        completion(true)
                    case .denied, .restricted, .notDetermined:
                        // 未授权（包括用户拒绝、系统限制、未决定）
                        completion(false)
                    @unknown default:
                        completion(false)
                    }
                }
            }
        } else {
            // iOS 14 以下默认允许跟踪
            completion(true)
        }
    }
    
    /// 获取IDFA（需先获得授权）
    var idfa: String {
        if #available(iOS 14, *) {
            // iOS 14+ 需检查授权状态
            guard ATTrackingManager.trackingAuthorizationStatus == .authorized else {
                return ASIdentifierManager.shared().advertisingIdentifier.uuidString
//                return ""
            }
        }
        print(ASIdentifierManager.shared().advertisingIdentifier.uuidString)
        // 获取IDFA字符串
        return ASIdentifierManager.shared().advertisingIdentifier.uuidString
    }
}
