//
//  KeyboardManager.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/23.
//


import UIKit

/// 全局键盘管理器
class KeyboardManager: NSObject {
    static let shared = KeyboardManager()
    
    /// 键盘弹出时的偏移量
    private var keyboardOffset: CGFloat = 0
    /// 原始滚动视图偏移量
    private var originalScrollOffset: CGFloat = 0
    
    private override init() {
        super.init()
        setupNotifications()
    }
    
    /// 注册键盘通知
    private func setupNotifications() {
        NotificationCenter.default.addObserver(self,
                                               selector: #selector(keyboardWillShow(_:)),
                                               name: UIResponder.keyboardWillShowNotification,
                                               object: nil)
        
        NotificationCenter.default.addObserver(self,
                                               selector: #selector(keyboardWillHide(_:)),
                                               name: UIResponder.keyboardWillHideNotification,
                                               object: nil)
    }
    
    /// 键盘即将显示
    @objc private func keyboardWillShow(_ notification: NSNotification) {
        guard let userInfo = notification.userInfo,
              let keyboardFrame = userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect,
              let duration = userInfo[UIResponder.keyboardAnimationDurationUserInfoKey] as? TimeInterval,
              let curve = userInfo[UIResponder.keyboardAnimationCurveUserInfoKey] as? UInt else {
            return
        }
        
        // 获取当前正在编辑的输入框
        guard let activeField = UIResponder.safeCurrentFirstResponder as? UITextField else { return }
        
        // 计算输入框相对于窗口的位置
        let fieldFrame = activeField.convert(activeField.bounds, to: nil)
        let fieldBottom = fieldFrame.origin.y + fieldFrame.size.height
        
        // 计算键盘顶部位置（考虑安全区域）
        let window = UIApplication.shared.windows.first
        let safeAreaBottom = window?.safeAreaInsets.bottom ?? 0
        let keyboardTop = keyboardFrame.origin.y - safeAreaBottom
        
        // 如果输入框底部在键盘顶部之下，则需要上移
        if fieldBottom > keyboardTop {
            keyboardOffset = fieldBottom - keyboardTop + 16.w // 额外增加16pt间距
            
            // 查找最上层的滚动视图或视图控制器的view
            if let scrollView = findScrollView(for: activeField) {
                originalScrollOffset = scrollView.contentOffset.y
                let targetOffset = CGPoint(x: 0, y: keyboardOffset + originalScrollOffset)
                scrollView.setContentOffset(targetOffset, animated: true)
            } else if let viewController = findViewController(for: activeField) {
                UIView.animate(withDuration: duration, delay: 0, options: UIView.AnimationOptions(rawValue: curve), animations: {
                    viewController.view.transform = CGAffineTransform(translationX: 0, y: -self.keyboardOffset)
                })
            }
        }
    }
    
    /// 键盘即将隐藏
    @objc private func keyboardWillHide(_ notification: NSNotification) {
        guard let userInfo = notification.userInfo,
              let duration = userInfo[UIResponder.keyboardAnimationDurationUserInfoKey] as? TimeInterval,
              let curve = userInfo[UIResponder.keyboardAnimationCurveUserInfoKey] as? UInt else {
            return
        }
        
        // 恢复滚动视图位置
        if let activeField = UIResponder.safeCurrentFirstResponder as? UITextField {
            if let scrollView = findScrollView(for: activeField) {
                scrollView.setContentOffset(CGPoint(x: 0, y: originalScrollOffset), animated: true)
            } else if let viewController = findViewController(for: activeField) {
                UIView.animate(withDuration: duration, delay: 0, options: UIView.AnimationOptions(rawValue: curve), animations: {
                    viewController.view.transform = .identity
                })
            }
        }
        
        keyboardOffset = 0
    }
    
    /// 查找输入框所在的滚动视图
    private func findScrollView(for view: UIView) -> UIScrollView? {
        var superview = view.superview
        while superview != nil {
            if let scrollView = superview as? UIScrollView {
                return scrollView
            }
            superview = superview?.superview
        }
        return nil
    }
    
    /// 查找输入框所在的视图控制器
    private func findViewController(for view: UIView) -> UIViewController? {
        var responder: UIResponder? = view
        while responder != nil {
            if let viewController = responder as? UIViewController {
                return viewController
            }
            responder = responder?.next
        }
        return nil
    }
}
