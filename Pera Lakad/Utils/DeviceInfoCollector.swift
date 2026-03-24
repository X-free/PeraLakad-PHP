import UIKit
import Network
import CoreTelephony
import SystemConfiguration.CaptiveNetwork
import AdSupport
import CoreLocation
import DeviceKit

let kLastLoginTime = "kLastLoginTime"

class DeviceInfoCollector: NSObject {
    
    /// 收集所有设备信息并返回组装好的字典
    static func collectDeviceInfo() -> [String: Any] {
        // 系统基本信息
        let systemInfo = [
            "stormy": "ios",
            "languidly": UIDevice.current.systemVersion,
            "equal": collectBatteryInfo()
        ] as [String : Any]
        
        // 综合数据
        let generalData = collectGeneralData()
        
        // 硬件信息
        let hardwareData = collectHardwareData()
        
        // 网络信息
        let networkData = collectNetworkData()
        
        // 存储信息
        let storageData = collectStorageData()
        
        // 组装所有数据
        return [
            "stormy": systemInfo["stormy"] as Any,
            "languidly": systemInfo["languidly"] as Any,
            "attractive": UserDefaults.standard.integer(forKey: kLastLoginTime),
            "terms": Bundle.main.bundleIdentifier ?? "",
            "equal": systemInfo["equal"] as Any,
            "comparing": generalData,
            "refined": hardwareData,
            "fused": networkData,
            "witless": storageData
        ]
    }
    
    /// 收集电池信息
    private static func collectBatteryInfo() -> [String: Int] {
        UIDevice.current.isBatteryMonitoringEnabled = true
        defer { UIDevice.current.isBatteryMonitoringEnabled = false }
        
        let batteryLevel = Int(UIDevice.current.batteryLevel * 100)
        let isCharging = UIDevice.current.batteryState == .charging || UIDevice.current.batteryState == .full ? 1 : 0
        
        return [
            "moon": max(0, min(100, batteryLevel)),
            "firefly": isCharging
        ]
    }
    
    /// 收集综合数据
    private static func collectGeneralData() -> [String: Any] {
        // IDFV
        let idfv = CommonParamsInterceptor.shared.deviceInfo.idfv
        
        // IDFA
        let idfa = CommonParamsInterceptor.shared.idfa
        
        // MAC地址（WiFi BSSID）
        let macAddress = getWiFiBSSID() ?? ""
        
        // 系统当前时间（毫秒）
        let currentTime = Int(Date().timeIntervalSince1970 * 1000)
        
        // 是否使用代理
        let isProxy = checkProxy() ? 1 : 0
        
        // 是否使用VPN
        let isVPN = checkVPN() ? 1 : 0
        
        // 是否越狱
        let isJailbroken = checkJailbreak() ? 1 : 0
        
        // 是否是模拟器
        let isSimulator = 0
        
        // 设备语言
        let deviceLanguage = Locale.preferredLanguages.first ?? ""
        
        // 网络运营商名称
        let carrierName = getCarrierName() ?? ""
        
        // 网络类型
        let networkType = getNetworkType()
        
        // 时区ID
        let timeZone = TimeZone.current.abbreviation() ?? ""
        
        // 设备启动毫秒数
        let uptime = Int(ProcessInfo.processInfo.systemUptime * 1000)
        
        return [
            "shone": idfv,
            "illuminating": idfa,
            "betrayed": macAddress,
            "lengye": currentTime,
            "celebrities": isProxy,
            "countless": isVPN,
            "charmed": isJailbroken,
            "lustre": isSimulator,
            "jade": deviceLanguage,
            "carved": carrierName,
            "charm": networkType,
            "youth": timeZone,
            "youngster": uptime
        ]
    }
    
    /// 收集硬件信息
    private static func collectHardwareData() -> [String: Any] {
        let device = DeviceKit.Device.current
        
        // 设备屏幕尺寸
        let screenBounds = UIScreen.main.bounds
        let screenHeight = Int(screenBounds.height)
        let screenWidth = Int(screenBounds.width)
        
        // 设备名称
        let deviceName = UIDevice.current.name
        
        // 设备型号名称
        let deviceModelName = device.safeDescription
        
        // 设备原始型号
        let deviceRawModel = DeviceKit.Device.identifier
        
        // 物理尺寸
        let physicalSize = getDevicePhysicalSize()
        
        // 系统版本
        let systemVersion = UIDevice.current.systemVersion
        
        return [
            "containing": "",
            "distant": "iPhone", // 固定为iPhone
            "features": "",
            "youthful": screenHeight,
            "highlighted": screenWidth,
            "surrounding": deviceName,
            "handsome": deviceModelName,
            "stunning": deviceRawModel,
            "frowned": physicalSize,
            "flaws": systemVersion
        ]
    }
    
    /// 收集网络信息
    private static func collectNetworkData() -> [String: Any] {
        // 内网IP
        let internalIP = getInternalIPAddress() ?? ""
        
        // 当前WiFi信息
        let currentWifi = getCurrentWiFiInfo()
        
        // WiFi列表（仅包含当前WiFi）
        let wifiList = currentWifi.isEmpty ? [] : [currentWifi]
        
        // WiFi数量
        let wifiCount = currentWifi.isEmpty ? 0 : 1
        
        return [
            "seal": internalIP,
            "cultured": wifiList,
            "identity": currentWifi,
            "sentence": wifiCount
        ]
    }
    
    /// 收集存储信息
    private static func collectStorageData() -> [String: Int64] {
        // 总存储和可用存储
        let totalStorage = getTotalDiskSpace()
        let freeStorage = getFreeDiskSpace()
        
        // 总内存和可用内存
        let totalMemory = Int64(ProcessInfo.processInfo.physicalMemory)
        let freeMemory = getFreeMemory()
        
        return [
            "clan": freeStorage,
            "achieve": totalStorage,
            "fusion": totalMemory,
            "saver": freeMemory
        ]
    }
}

// MARK: - 辅助方法
extension DeviceInfoCollector {
    
    /// 获取WiFi BSSID
    private static func getWiFiBSSID() -> String? {
        guard let interfaces = CNCopySupportedInterfaces() as? [String] else { return nil }
        
        for interface in interfaces {
            guard let interfaceInfo = CNCopyCurrentNetworkInfo(interface as CFString) as? [String: AnyObject] else { continue }
            return interfaceInfo[kCNNetworkInfoKeyBSSID as String] as? String
        }
        return nil
    }
    
    /// 检查是否使用代理
    private static func checkProxy() -> Bool {
        let proxySettings = CFNetworkCopySystemProxySettings()?.takeRetainedValue() as? [AnyHashable: Any] ?? [:]
        return proxySettings.count > 0
    }
    
    /// 检查是否使用VPN
    private static func checkVPN() -> Bool {
        let cfDict = CFNetworkCopySystemProxySettings()?.takeRetainedValue()
        guard let dict = cfDict as? [String: Any],
              let scopes = dict["__SCOPED__"] as? [String: Any] else {
            return false
        }
        
        for (key, _) in scopes {
            if key.lowercased().contains("vpn") || key.lowercased().contains("tun") || key.lowercased().contains("tap") {
                return true
            }
        }
        return false
    }
    
    /// 检查是否越狱
    private static func checkJailbreak() -> Bool {
#if targetEnvironment(simulator)
        return false
#else
        let paths = [
            "/Applications/Cydia.app",
            "/Library/MobileSubstrate/MobileSubstrate.dylib",
            "/bin/bash",
            "/usr/sbin/sshd",
            "/etc/apt"
        ]
        
        return paths.contains { FileManager.default.fileExists(atPath: $0) }
#endif
    }
    
    /// 获取运营商名称
    private static func getCarrierName() -> String? {
        let networkInfo = CTTelephonyNetworkInfo()
        let carriers = networkInfo.serviceSubscriberCellularProviders
        
        return carriers?.values.compactMap { $0.carrierName }.first
    }
    
    /// 获取网络类型
    private static func getNetworkType() -> String {
        let reachability = SCNetworkReachabilityCreateWithName(nil, "www.apple.com")
        var flags = SCNetworkReachabilityFlags()
        SCNetworkReachabilityGetFlags(reachability!, &flags)
        
        if flags.contains(.isWWAN) {
            let networkInfo = CTTelephonyNetworkInfo()
            if #available(iOS 12.0, *) {
                if let serviceType = networkInfo.serviceCurrentRadioAccessTechnology?.values.first {
                    if #available(iOS 14.1, *) {
                        switch serviceType {
                        case CTRadioAccessTechnologyGPRS,
                            CTRadioAccessTechnologyEdge,
                        CTRadioAccessTechnologyCDMA1x:
                            return "2G"
                        case CTRadioAccessTechnologyWCDMA,
                            CTRadioAccessTechnologyHSDPA,
                            CTRadioAccessTechnologyHSUPA,
                            CTRadioAccessTechnologyCDMAEVDORev0,
                            CTRadioAccessTechnologyCDMAEVDORevA,
                            CTRadioAccessTechnologyCDMAEVDORevB,
                        CTRadioAccessTechnologyeHRPD:
                            return "3G"
                        case CTRadioAccessTechnologyLTE:
                            return "4G"
                        case CTRadioAccessTechnologyNR:
                            return "5G"
                        default:
                            return "OTHER"
                        }
                    } else {
                        // Fallback on earlier versions
                    }
                }
            }
            return "OTHER"
        } else if flags.contains(.reachable) {
            return "WIFI"
        } else {
            return "OTHER"
        }
    }
    
    /// 获取设备物理尺寸
    private static func getDevicePhysicalSize() -> String {
        let device = DeviceKit.Device.current
        return "\(device.diagonal)"
    }
    
    /// 获取当前WiFi信息
    private static func getCurrentWiFiInfo() -> [String: String] {
        guard let interfaces = CNCopySupportedInterfaces() as? [String] else { return [:] }
        
        for interface in interfaces {
            guard let interfaceInfo = CNCopyCurrentNetworkInfo(interface as CFString) as? [String: AnyObject] else { continue }
            
            let ssid = interfaceInfo[kCNNetworkInfoKeySSID as String] as? String ?? ""
            let bssid = interfaceInfo[kCNNetworkInfoKeyBSSID as String] as? String ?? ""
            
            return [
                "absolutely": ssid,
                "alertness": bssid,
                "betrayed": bssid,
                "caution": ssid
            ]
        }
        
        return [:]
    }
    
    /// 获取内网IP地址
    private static func getInternalIPAddress() -> String? {
        var address: String?
        
        // Get list of all interfaces on the local machine:
        var ifaddr: UnsafeMutablePointer<ifaddrs>?
        guard getifaddrs(&ifaddr) == 0 else { return nil }
        defer { freeifaddrs(ifaddr) }
        
        var ptr = ifaddr
        while ptr != nil {
            defer { ptr = ptr?.pointee.ifa_next }
            
            let interface = ptr?.pointee
            let addrFamily = interface?.ifa_addr.pointee.sa_family ?? UInt8(0)
            
            // Check for IPv4 or IPv6 interface:
            if addrFamily == UInt8(AF_INET) || addrFamily == UInt8(AF_INET6) {
                
                // Check interface name:
                let name = String(cString: (interface?.ifa_name)!)
                if name == "en0" {
                    // Convert interface address to a human readable string:
                    var hostname = [CChar](repeating: 0, count: Int(NI_MAXHOST))
                    getnameinfo(interface?.ifa_addr, socklen_t((interface?.ifa_addr.pointee.sa_len)!),
                                &hostname, socklen_t(hostname.count),
                                nil, socklen_t(0), NI_NUMERICHOST)
                    address = String(cString: hostname)
                }
            }
        }
        
        return address
    }
    
    /// 获取总磁盘空间
    private static func getTotalDiskSpace() -> Int64 {
        do {
            let attributes = try FileManager.default.attributesOfFileSystem(forPath: NSHomeDirectory())
            return attributes[.systemSize] as? Int64 ?? 0
        } catch {
            return 0
        }
    }
    
    /// 获取可用磁盘空间
    private static func getFreeDiskSpace() -> Int64 {
        do {
            let attributes = try FileManager.default.attributesOfFileSystem(forPath: NSHomeDirectory())
            return attributes[.systemFreeSize] as? Int64 ?? 0
        } catch {
            return 0
        }
    }
    
    /// 获取可用内存
    private static func getFreeMemory() -> Int64 {
        var pageSize: vm_size_t = 0
        var vmStats = vm_statistics_data_t()
        var count: mach_msg_type_number_t = UInt32(MemoryLayout<vm_statistics_data_t>.size) / UInt32(MemoryLayout<integer_t>.size)
        
        // 获取页大小
        let pageSizeKerr = host_page_size(mach_host_self(), &pageSize)
        guard pageSizeKerr == KERN_SUCCESS else {
            print("获取页大小失败: \(pageSizeKerr)")
            return 0
        }
        
        // 获取虚拟内存统计信息
        let vmKerr = withUnsafeMutablePointer(to: &vmStats) {
            $0.withMemoryRebound(to: integer_t.self, capacity: Int(count)) {
                host_statistics(mach_host_self(),
                                HOST_VM_INFO,
                                $0,
                                &count)
            }
        }
        
        guard vmKerr == KERN_SUCCESS else {
            print("获取虚拟内存信息失败: \(vmKerr)")
            return -1
        }
        
        return Int64(vm_page_size) * Int64(vmStats.free_count + vmStats.inactive_count)
    }
}

// 使用示例
/*
 // 收集设备信息
 let deviceInfo = DeviceInfoCollector.collectDeviceInfo()
 
 // 打印结果
 if let jsonData = try? JSONSerialization.data(withJSONObject: deviceInfo, options: .prettyPrinted),
 let jsonString = String(data: jsonData, encoding: .utf8) {
 print("设备信息:\n\(jsonString)")
 }
 */
