//
//  LocationData.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/27.
//


import CoreLocation
import UIKit

// 定位信息模型
struct LocationData {
    let latitude: Double       // 经度
    let longitude: Double      // 纬度
    let country: String        // 国家
    let countryCode: String    // 国家编码
    let administrativeArea: String  // 省
    let locality: String       // 市
    let thoroughfare: String   // 街道
}

class ModernLocationManager: NSObject {
    static let shared = ModernLocationManager()
    private let locationManager = CLLocationManager()
    private var completion: ((LocationData) -> Void)?
    
    private override init() {
        super.init()
        setupLocationManager()
    }
    
    // 配置定位管理器
    private func setupLocationManager() {
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyHundredMeters
    }
    
    /// 获取位置信息（经纬度及详细地址）
    /// - Parameter completion: 结果回调
    func fetchLocation(completion: @escaping (LocationData) -> Void) {
        self.completion = completion
        
        // 检查权限状态
        switch locationManager.authorizationStatus {
        case .notDetermined:
            locationManager.requestWhenInUseAuthorization()
        case .authorizedWhenInUse, .authorizedAlways:
            startLocationUpdates()
        default:
            // 权限不足时返回空数据结构
            let emptyData = LocationData(
                latitude: 0,
                longitude: 0,
                country: "",
                countryCode: "",
                administrativeArea: "",
                locality: "",
                thoroughfare: ""
            )
            completion(emptyData)
        }
    }
    
    // 开始定位
    private func startLocationUpdates() {
        locationManager.startUpdatingLocation()
    }
    
    // 停止定位
    private func stopLocationUpdates() {
        locationManager.stopUpdatingLocation()
    }
    
    // 存储经纬度到UserDefaults
    private func saveCoordinates(latitude: Double, longitude: Double) {
        UserDefaults.standard.set(latitude, forKey: kLastLat)
        UserDefaults.standard.set(longitude, forKey: kLastLon)
        UserDefaults.standard.synchronize()
    }
}

// 扩展：CLLocationManagerDelegate
extension ModernLocationManager: CLLocationManagerDelegate {
    // 权限状态变化
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            startLocationUpdates()
        default:
            if let completion = completion {
                let emptyData = LocationData(
                    latitude: 0,
                    longitude: 0,
                    country: "",
                    countryCode: "",
                    administrativeArea: "",
                    locality: "",
                    thoroughfare: ""
                )
                completion(emptyData)
            }
        }
    }
    
    // 获取位置成功
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else { return }
        stopLocationUpdates()
        
        // 存储经纬度
        saveCoordinates(latitude: location.coordinate.latitude, longitude: location.coordinate.longitude)
        
        // 逆地理编码
        CLGeocoder().reverseGeocodeLocation(location) { [weak self] placemarks, _ in
            guard let self = self, let completion = self.completion else { return }
            
            let placemark = placemarks?.first
            let locationData = LocationData(
                latitude: location.coordinate.latitude,
                longitude: location.coordinate.longitude,
                country: placemark?.country ?? "",
                countryCode: placemark?.isoCountryCode ?? "",
                administrativeArea: placemark?.administrativeArea ?? "",
                locality: placemark?.locality ?? "",
                thoroughfare: placemark?.thoroughfare ?? ""
            )
            
            completion(locationData)
        }
    }
    
    // 定位失败
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        stopLocationUpdates()
        
        if let completion = completion {
            let emptyData = LocationData(
                latitude: 0,
                longitude: 0,
                country: "",
                countryCode: "",
                administrativeArea: "",
                locality: "",
                thoroughfare: ""
            )
            completion(emptyData)
        }
    }
}

// 使用示例
/*
// 在视图控制器中调用
func getCurrentLocation() {
    ModernLocationManager.shared.fetchLocation { locationData in
        // 主线程更新UI
        DispatchQueue.main.async {
            print("经度: \(locationData.longitude)")
            print("纬度: \(locationData.latitude)")
            print("国家: \(locationData.country)")
            print("国家编码: \(locationData.countryCode)")
            print("省: \(locationData.administrativeArea)")
            print("市: \(locationData.locality)")
            print("街道: \(locationData.thoroughfare)")
            
            // 在这里使用定位数据
        }
    }
}
*/
