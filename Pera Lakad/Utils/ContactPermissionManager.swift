import UIKit
import Contacts

@MainActor
class ContactPermissionManager {
    static let shared = ContactPermissionManager()
    private init() {}
    
    /// 检查完整的权限状态（包含limited）
    func checkPermissionStatus() -> CNAuthorizationStatus {
        CNContactStore.authorizationStatus(for: .contacts)
    }
    
    /// 请求联系人权限（处理所有状态，包括limited）
    func requestPermission() async -> CNAuthorizationStatus {
        let currentStatus = checkPermissionStatus()
        
        // 已确定的状态直接返回
        if currentStatus != .notDetermined {
            return currentStatus
        }
        
        // 未授权状态，发起请求
        do {
            let (granted) = try await CNContactStore().requestAccess(for: .contacts)
            return granted ? .authorized : .denied
        } catch {
            print("权限请求错误: \(error)")
            return .denied
        }
    }
    
    /// 处理权限结果（根据不同状态执行对应逻辑）
    func handlePermissionResult(_ status: CNAuthorizationStatus) async -> Bool {
        switch status {
        case .authorized:
            print("拥有完整联系人权限")
            return true
        case .limited:
            print("拥有有限联系人权限（仅部分联系人）")
//            await showPermissionAlert()
//            return false
            return true
        case .denied, .restricted:
            print("无联系人权限（被拒绝或受限制）")
            await showPermissionAlert()
            return false
        case .notDetermined:
            print("权限未确定（需要重新请求）")
            return false
        @unknown default:
            print("未知权限状态")
            return false
        }
    }
    
    /// 跳转到应用设置页面
    func openAppSettings() {
        guard let settingsURL = URL(string: UIApplication.openSettingsURLString),
              UIApplication.shared.canOpenURL(settingsURL) else {
            return
        }
        Task {
            await UIApplication.shared.open(settingsURL)
        }
    }
    
    /// 显示权限提示弹窗（区分有限权限和完全拒绝）
    private func showPermissionAlert() async {
        let status = checkPermissionStatus()
        var message: String
        
        if #available(iOS 18.0, *) {
            if status == .limited {
                message = "Please enable contact permissions in the Settings to use this function"
            } else {
                message = "Please enable contact permissions in the Settings to use this function"
            }
        } else {
            message = "Please enable contact permissions in the Settings to use this function"
        }
        
        let alert = UIAlertController(
            title: "Title",
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in
            self.openAppSettings()
        })
        getTopVC()?.present(alert, animated: true)
    }
}
