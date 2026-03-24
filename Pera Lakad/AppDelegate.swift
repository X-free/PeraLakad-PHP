//
//  AppDelegate.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/12.
//

import UIKit
import IQKeyboardManagerSwift

// com.ice.Pera-Lakad

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        
        _ = UserManager.shared
        _ = FirstResponderTracker.shared
        _ = KeyboardManager.shared
        CommonParamsInterceptor.shared.updateSessionId(UserManager.shared.userId)
//        CommonParamsInterceptor.shared.idfa = UserDefaults.standard.string(forKey: kIdfa) ?? ""
        
        window = UIWindow(frame: UIScreen.main.bounds)
        if UserManager.isLogin() {
            window?.rootViewController = MainTabBarController(nibName: nil, bundle: nil)
        } else {
            window?.rootViewController = LoginViewController()
        }
        window?.makeKeyAndVisible()
        
        IQKeyboardManager.shared.isEnabled = true
        IQKeyboardManager.shared.resignOnTouchOutside = true
        IQKeyboardManager.shared.enableAutoToolbar = true
        IQKeyboardManager.shared.toolbarConfiguration.previousNextDisplayMode = .alwaysHide
        
        return true
    }
}

