//
//  ProgressHUD.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/14.
//

import UIKit
import SnapKit

// HUD类型枚举
enum HUDType {
    case loading
    case toast(message: String)
}

// HUD配置类
class HUDConfig {
    static var shared = HUDConfig()
    
    /// Toast默认显示时间
    var toastDefaultDuration: TimeInterval = 3.0
    
    /// 默认是否阻止用户交互
    var defaultBlockUserInteraction: Bool = true
    
    /// Loading指示器颜色
    var loadingTintColor: UIColor = .white
    
    /// Loading背景颜色
    var loadingBackgroundColor: UIColor = UIColor.black.withAlphaComponent(0.7)
    
    /// Toast背景颜色
    var toastBackgroundColor: UIColor = UIColor.black.withAlphaComponent(0.7)
    
    /// Toast文本颜色
    var toastTextColor: UIColor = .white
    
    /// Toast圆角
    var toastCornerRadius: CGFloat = 8.w
    
    /// Toast内边距
    var toastPadding: UIEdgeInsets = UIEdgeInsets(top: 10.w, left: 16.w, bottom: 10.w, right: 16.w)
}

// HUD管理类
class ProgressHUD {
    static let shared = ProgressHUD()
    
    // 单例防止外部初始化
    private init() {}
    
    // 当前显示的HUD
    private var currentHUD: HUDView?
    private var currentType: HUDType?
    
    // 显示Loading
    func showLoading(blockUserInteraction: Bool? = nil) {
        // 如果当前已经是loading，则直接返回
        if case .loading = currentType {
            return
        }
        
        // 移除当前HUD
        hideCurrentHUD()
        
        // 创建新的HUD
        let blockInteraction = blockUserInteraction ?? HUDConfig.shared.defaultBlockUserInteraction
        let hud = HUDView(type: .loading, blockUserInteraction: blockInteraction)
        currentHUD = hud
        currentType = .loading
        
        // 添加到窗口并显示
        addToWindow(hud)
    }
    
    // 显示Toast
    func showToast(_ message: String, duration: TimeInterval? = nil, blockUserInteraction: Bool? = nil) {
        // 移除当前HUD
        hideCurrentHUD()
        
        // 创建新的HUD
        let showDuration = duration ?? HUDConfig.shared.toastDefaultDuration
        let blockInteraction = blockUserInteraction ?? HUDConfig.shared.defaultBlockUserInteraction
        let hud = HUDView(type: .toast(message: message), blockUserInteraction: blockInteraction)
        currentHUD = hud
        currentType = .toast(message: message)
        
        // 添加到窗口并显示
        addToWindow(hud)
        
        // 自动隐藏
        DispatchQueue.main.asyncAfter(deadline: .now() + showDuration) { [weak self] in
            self?.hide()
        }
    }
    
    // 隐藏当前显示的HUD
    func hide() {
        hideCurrentHUD()
        currentType = nil
    }
    
    // 移除当前HUD
    private func hideCurrentHUD() {
        guard let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow }) else { return }
        if let currentHUD = currentHUD {
            currentHUD.alpha = 0
            currentHUD.removeFromSuperview()
            self.currentHUD = nil
        }
        if let view = window.viewWithTag(9999) {
            view.removeFromSuperview()
        }
    }
    
    // 添加到窗口
    private func addToWindow(_ hud: HUDView) {
        guard let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow }) else { return }
        hud.tag = 9999
        window.addSubview(hud)
        hud.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        // 显示动画
        hud.alpha = 0
        UIView.animate(withDuration: 0.25) {
            hud.alpha = 1
        }
    }
}

// HUD视图类
class HUDView: UIView {
    private let type: HUDType
    private let blockUserInteraction: Bool
    
    init(type: HUDType, blockUserInteraction: Bool) {
        self.type = type
        self.blockUserInteraction = blockUserInteraction
        super.init(frame: .zero)
        setupView()
        setupSubviews()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView() {
        backgroundColor = .clear
        isUserInteractionEnabled = blockUserInteraction
        
        // 如果需要阻止用户交互，添加半透明遮罩
        if blockUserInteraction {
            let maskView = UIView()
            maskView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
            addSubview(maskView)
        }
    }
    
    private func setupSubviews() {
        switch type {
        case .loading:
            setupLoadingView()
        case .toast(let message):
            setupToastView(message: message)
        }
    }
    
    // 设置Loading视图
    private func setupLoadingView() {
        let container = UIView()
        container.backgroundColor = HUDConfig.shared.loadingBackgroundColor
        container.layer.cornerRadius = 10.w
        addSubview(container)
        
        let activityIndicator = UIActivityIndicatorView(style: .large)
        activityIndicator.color = HUDConfig.shared.loadingTintColor
        activityIndicator.startAnimating()
        container.addSubview(activityIndicator)
        
        // 使用SnapKit布局
        container.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.width.height.equalTo(80.w)
        }
        
        activityIndicator.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
    }
    
    // 设置Toast视图
    private func setupToastView(message: String) {
        let container = UIView()
        container.backgroundColor = HUDConfig.shared.toastBackgroundColor
        container.layer.cornerRadius = HUDConfig.shared.toastCornerRadius
        container.clipsToBounds = true
        addSubview(container)
        
        let label = UILabel()
        label.text = message
        label.textColor = HUDConfig.shared.toastTextColor
        label.font = UIFont.systemFont(ofSize: 14.w)
        label.numberOfLines = 0
        label.textAlignment = .center
        container.addSubview(label)
        
        // 使用SnapKit布局
        container.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.left.greaterThanOrEqualToSuperview().offset(20.w)
            make.right.lessThanOrEqualToSuperview().offset(-20.w)
        }
        
        label.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(HUDConfig.shared.toastPadding)
        }
    }
}
