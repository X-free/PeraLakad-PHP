//
//  LocationPermissionManager.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/23.
//


import UIKit
import CoreLocation
class LocationPermissionManager: NSObject, CLLocationManagerDelegate {
    static let shared = LocationPermissionManager()
    private let locationManager = CLLocationManager()
    private var permissionCompletion: ((Bool) -> Void)?
    private override init() {
        super.init()
        locationManager.delegate = self
    }
    /// 判断定位权限，无权限则申请，返回最终权限结果
    ///- Parameter completion: 权限结果回调（true：有权限，false：无权限）
    func checkAndRequestLocationPermission (completion: @escaping (Bool) -> Void) {
        let status = locationManager.authorizationStatus
        switch status {
        case .notDetermined:
            // 未决定，申请权限
            permissionCompletion = completion
            locationManager.requestWhenInUseAuthorization ()
        case .authorizedWhenInUse, .authorizedAlways:
            // 已有权限
            completion (true)
        case .denied, .restricted:
            // 拒绝或受限制，无权限
            completion (false)
        @unknown default:
            completion (false)
        }
    }
    // MARK: - CLLocationManagerDelegate
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        guard let completion = permissionCompletion else { return }
        let status = manager.authorizationStatus
        switch status {
        case .authorizedWhenInUse, .authorizedAlways:
            completion (true)
        case .denied, .restricted:
            completion (false)
        case .notDetermined:
            print("等待中...")
        @unknown default:
            completion (false)
        }
        // 清空回调，避免重复调用
        permissionCompletion = nil
    }
}
