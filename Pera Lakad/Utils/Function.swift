//
//  Function.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/23.
//

import Foundation
import UIKit

let scheme = "lakad://kad.d.app/"

func isEmptyStr(_ str: String?) -> Bool {
    return str == nil || str!.isEmpty
}

func isEmptyList(_ list: [Any]?) -> Bool {
    return list == nil || list!.isEmpty
}

var appVersion: String {
    Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0.0"
}

func encoding(url: String) -> String {
    return url.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? url
}

/// 混淆
var confusionString: String {
    let letters = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    return String((0..<16).map{ _ in letters.randomElement()! })
}

/// 拼接公共参数
func addCommomParams(_ urlStr: String) -> String {
    if let url = URL(string: urlStr) {
        if var urlComponents = URLComponents(url: url, resolvingAgainstBaseURL: false) {
            var queryItems = urlComponents.queryItems ?? []
            
            // 添加公共参数到URL查询
            CommonParamsInterceptor.shared.commonParams.forEach { key, value in
                if !queryItems.contains(where: { $0.name == key }) {
                    queryItems.append(URLQueryItem(name: key, value: value))
                }
            }
            
            urlComponents.queryItems = queryItems
            return urlComponents.url?.absoluteString ?? urlStr
        }
    }
    return urlStr
}

func pushNativeOrH5(url: String) {
    let app: AppDelegate = UIApplication.shared.delegate as! AppDelegate
    let tabbar = app.window?.rootViewController as? MainTabBarController
    let navBar = tabbar?.selectedViewController as? BaseNavigationController
    if url.contains(scheme) {
        if url.contains("dolphinGarli") { // 设置页
            navBar?.popToRootViewController(animated: true)
            tabbar?.selectedIndex = 2
            let vc = SettingViewController()
            let currentNav = tabbar?.selectedViewController as? BaseNavigationController
            currentNav?.pushViewController(vc, animated: true)
        } else if url.contains("pizzaWineApr") { // 首页
            navBar?.popToRootViewController(animated: true)
            tabbar?.selectedIndex = 0
        } else if url.contains("onionRadishE") { // 登录
            app.window?.rootViewController = LoginViewController()
            app.window?.makeKeyAndVisible()
        } else if url.contains("xylophonistB") { // 产品详情
            let vc = ProductViewController()
            if let theUrl = URL(string: url) {
                let allParams = theUrl.parameters
                vc.id = allParams["ruyan"] ?? ""
            } else {
                vc.id = ""
            }
            navBar?.pushViewController(vc, animated: true)
        }
    } else {
        let vc = WebViewController()
        vc.url = encoding(url: addCommomParams(url))
        navBar?.pushViewController(vc, animated: true)
    }
}

///- Returns: 当前显示的 UIViewController?（无则返回 nil）
func getTopVC () -> UIViewController? {
    guard let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow }) else { return nil }
    // 2. 从窗口根 VC 开始，递归查找最上层显示的 VC
    return findVisibleViewController (from: window.rootViewController)
}
/// 递归查找最上层显示的 VC（内部辅助方法）
private func findVisibleViewController (from vc: UIViewController?) -> UIViewController? {
    guard let currentVC = vc else { return nil }
    // 场景 1：如果是导航控制器，取其顶层 VC
    if let navVC = currentVC as? UINavigationController {
        return findVisibleViewController (from: navVC.topViewController)
    }
    // 场景 2：如果是标签栏控制器，取其选中的 VC
    if let tabVC = currentVC as? UITabBarController {
        return findVisibleViewController (from: tabVC.selectedViewController)
    }
    // 场景 3：如果是容器 VC（如 UIPageViewController、自定义容器 VC），取其可见子 VC
    if let containerVC = currentVC as? UIPageViewController {
        return findVisibleViewController (from: containerVC.viewControllers?.first)
    }
    // 场景 4：如果有模态弹出的 VC，取最上层模态 VC
    if let presentedVC = currentVC.presentedViewController {
        // 处理模态弹窗是 UINavigationController 的情况（如模态弹出带导航的 VC）
        return findVisibleViewController (from: presentedVC)
    }
    // 场景 5：当前 VC 是普通 VC，且无嵌套 / 模态，直接返回
    return currentVC
}

