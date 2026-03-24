//
//  ReportUtils.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/31.
//
import Foundation

// 纬度
let kLastLat = "lastKnownLatitude"
// 经度
let kLastLon = "lastKnownLongitude"

let kRegisterBeginTime = "registerBeginTime"

let kRegisterEndTime = "registerEndTime"

class ReportUtils {
    static let shared = ReportUtils()
    
    func reportAddress() {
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
                
                NetworkManager.shared.post(path: "/ppl/between", parameters: [
                    "tongued": locationData.country,
                    "sharp": locationData.countryCode,
                    "tooth": locationData.administrativeArea,
                    "shrouding": locationData.locality,
                    "leisurely": locationData.thoroughfare,
                    "rousing": "\(locationData.longitude)",
                    "rendered": "\(locationData.latitude)",
                    "peaceful": confusionString,
                    "frostiness": confusionString
                ], showLoading: false, showError: false) { (result: ZBHttpResult<BaseModel>?, error: Error?) in
                    if let result = result, result.yu == "0" {
                        print("++++++ report success")
                    }
                }
                
                if let registerBeginTime = UserDefaults.standard.string(forKey: kRegisterBeginTime), !registerBeginTime.isEmpty, let registerEndTime = UserDefaults.standard.string(forKey: kRegisterEndTime), !registerEndTime.isEmpty {
                    ReportUtils.shared.reportPoint(productId: "", type: "1", beginTime: registerBeginTime, endTime: registerEndTime)
                }
            }
        }
    }
    
    func reportDeviceInfo() {
        let deviceInfo = DeviceInfoCollector.collectDeviceInfo()
        guard let jsonData = try? JSONSerialization.data(
            withJSONObject: deviceInfo,
            options: []
        ) else {
            print("JSON序列化失败")
            return
        }
        let base64String = jsonData.base64EncodedString()
        
        NetworkManager.shared.post(path: "/ppl/amazingelder", parameters: [
            "concerned": base64String
        ], showLoading: false, showError: false) { (result: ZBHttpResult<BaseModel>?, error: Error?) in
            if let result = result, result.yu == "0" {
                print("++++++++++++++ report success")
            }
        }
    }
    
    func reportPoint(productId: String, type: String, beginTime: String, endTime: String, orderId: String = "") {
        ModernLocationManager.shared.fetchLocation { data in
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + .seconds(3)) {
            NetworkManager.shared.post(path: "/ppl/breast", parameters: [
                "abnormal": productId,
                "west": type,
                "brightly": orderId,
                "east": CommonParamsInterceptor.shared.deviceInfo.idfv,
                "lined": CommonParamsInterceptor.shared.idfa,
                "rousing": "\(UserDefaults.standard.value(forKey: kLastLon) ?? 0)",
                "rendered": "\(UserDefaults.standard.value(forKey: kLastLat) ?? 0)",
                "based": beginTime.removingDecimalPart(),
                "sneer": endTime.removingDecimalPart(),
                "visible": confusionString
            ], showLoading: false, showError: false) { (result: ZBHttpResult<BaseModel>?, error: Error?) in
                if let result = result, result.yu == "0" {
                    print("+++++++++++++++++++++++++ report success")
                    if type == "1" {
                        UserDefaults.standard.removeObject(forKey: kRegisterBeginTime)
                        UserDefaults.standard.removeObject(forKey: kRegisterEndTime)
                        UserDefaults.standard.synchronize()
                    }
                }
            }
        }
    }
}

extension String {
    /// 去掉字符串中的小数部分，返回整数部分字符串
    func removingDecimalPart() -> String {
        // 查找小数点的位置
        if let dotIndex = self.firstIndex(of: ".") {
            // 截取小数点前的部分
            return String(self[..<dotIndex])
        } else {
            // 如果没有小数点，返回原字符串
            return self
        }
    }
}
