//
//  ScreenUtils.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/14.
//


import UIKit

/// 全局设备与布局属性工具类
struct ScreenUtils {
    // MARK: - 屏幕尺寸
    /// 屏幕宽度（设备物理宽度）
    static let screenWidth: CGFloat = UIScreen.main.bounds.width
    
    /// 屏幕高度（设备物理高度）
    static let screenHeight: CGFloat = UIScreen.main.bounds.height
    
    // MARK: - 状态栏高度
    /// 状态栏高度（含刘海屏的顶部安全区）
    static let statusHeight: CGFloat = {
        if #available(iOS 13.0, *) {
            // iOS 13+ 从当前窗口获取状态栏高度
            return UIApplication.shared.windows.first?.windowScene?.statusBarManager?.statusBarFrame.height ?? 20
        } else {
            // iOS 13以下直接获取
            return UIApplication.shared.statusBarFrame.height
        }
    }()
    
    // MARK: - 导航栏高度
    /// 导航栏高度（不含状态栏，纯导航栏本身高度）
    static let navHeight: CGFloat = 44.0
    
    /// 导航栏总高度（含状态栏：导航栏高度 + 状态栏高度）
    static let navTotalHeight: CGFloat = navHeight + statusHeight
    
    // MARK: - TabBar高度
    /// TabBar高度（不含底部安全区）
    static let tabBarHeight: CGFloat = 49.0
    
    /// TabBar总高度（含底部安全区：TabBar高度 + 底部安全距离）
    static let tabBarTotalHeight: CGFloat = tabBarHeight + safeAreaBottom
    
    // MARK: - 安全区距离
    /// 底部安全距离（刘海屏底部的额外高度，非刘海屏为0）
    static let safeAreaBottom: CGFloat = {
        if #available(iOS 11.0, *) {
            return UIApplication.shared.windows.first?.safeAreaInsets.bottom ?? 0
        } else {
            return 0
        }
    }()
    
    /// 顶部安全距离（通常与状态栏高度一致，刘海屏可能有差异）
    static let safeAreaTop: CGFloat = {
        if #available(iOS 11.0, *) {
            return UIApplication.shared.windows.first?.safeAreaInsets.top ?? 0
        } else {
            return 0
        }
    }()
}
