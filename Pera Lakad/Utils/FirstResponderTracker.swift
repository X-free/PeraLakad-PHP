//
//  FirstResponderTracker.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/31.
//


import UIKit
import ObjectiveC.runtime

// 全局存储当前第一响应者
private var currentFirstResponder: UIResponder?

extension UIResponder {
    /// 安全获取当前第一响应者
    static var safeCurrentFirstResponder: UIResponder? {
        currentFirstResponder
    }
}

final class FirstResponderTracker {
    static let shared = FirstResponderTracker()
    
    private init() {
        hookBecomeFirstResponder()
        hookResignFirstResponder()
    }
    
    // 钩子：监听成为第一响应者
    private func hookBecomeFirstResponder() {
        let originalSelector = #selector(UIResponder.becomeFirstResponder)
        let swizzledSelector = #selector(UIResponder.track_becomeFirstResponder)
        
        guard let originalMethod = class_getInstanceMethod(UIResponder.self, originalSelector),
              let swizzledMethod = class_getInstanceMethod(UIResponder.self, swizzledSelector) else {
            return
        }
        
        method_exchangeImplementations(originalMethod, swizzledMethod)
    }
    
    // 钩子：监听放弃第一响应者
    private func hookResignFirstResponder() {
        let originalSelector = #selector(UIResponder.resignFirstResponder)
        let swizzledSelector = #selector(UIResponder.track_resignFirstResponder)
        
        guard let originalMethod = class_getInstanceMethod(UIResponder.self, originalSelector),
              let swizzledMethod = class_getInstanceMethod(UIResponder.self, swizzledSelector) else {
            return
        }
        
        method_exchangeImplementations(originalMethod, swizzledMethod)
    }
}

extension UIResponder {
    // 替换方法：处理成为第一响应者
    @objc func track_becomeFirstResponder() -> Bool {
        let result = track_becomeFirstResponder()
        currentFirstResponder = self
        return result
    }
    
    // 替换方法：处理放弃第一响应者
    @objc func track_resignFirstResponder() -> Bool {
        let result = track_resignFirstResponder()
        if currentFirstResponder === self {
            currentFirstResponder = nil
        }
        return result
    }
}
