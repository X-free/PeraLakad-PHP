//
//  AuthHeader.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/17.
//

import UIKit

class AuthHeader: UIView {
    
    // 图标尺寸固定为48x48（已乘以w）
    private let iconSize: CGSize = CGSize(width: 48.w, height: 48.w)
    
    // 虚线样式
    var dashColor: UIColor = .lightText {
        didSet {
            updateDashStyles()
        }
    }
    
    var dashLineWidth: CGFloat = 2 {
        didSet {
            updateDashStyles()
        }
    }
    
    var dashLength: CGFloat = 2.w {
        didSet {
            updateDashStyles()
        }
    }
    
    var dashSpacing: CGFloat = 2.w {
        didSet {
            updateDashStyles()
        }
    }
    
    // 存储图标和虚线
    private var iconViews: [UIImageView] = []
    var dashViews: [DashedLineView] = []
    
    // 初始化
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .clear
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // 通过图标数组设置图标
    func setIcons(_ icons: [UIImage?]) {
        guard !icons.isEmpty else { return }
        
        // 清除现有视图
        iconViews.forEach { $0.removeFromSuperview() }
        dashViews.forEach { $0.removeFromSuperview() }
        iconViews.removeAll()
        dashViews.removeAll()
        
        // 添加新的图标和虚线
        for i in 0..<icons.count {
            // 创建图标
            let iconView = createIconView(image: icons[i])
            iconViews.append(iconView)
            addSubview(iconView)
            
            // 创建虚线（最后一个图标后不添加）
            if i != icons.count - 1 {
                let dashView = createDashView()
                dashViews.append(dashView)
                addSubview(dashView)
            }
        }
        
        // 布局所有元素
        layoutElements()
    }
    
    // 创建单个图标视图
    private func createIconView(image: UIImage?) -> UIImageView {
        let imageView = UIImageView()
        imageView.image = image
        imageView.tintColor = .black
        imageView.contentMode = .scaleAspectFit
        imageView.frame = CGRect(x: 0, y: 0, width: iconSize.width, height: iconSize.height)
        return imageView
    }
    
    // 创建虚线视图
    private func createDashView() -> DashedLineView {
        let dashView = DashedLineView()
        dashView.direction = .horizontal
        dashView.dashColor = dashColor
        dashView.lineWidth = dashLineWidth
        dashView.dashLength = dashLength
        dashView.dashSpacing = dashSpacing
        dashView.frame = CGRect(x: 0, y: 0, width: 0, height: dashLineWidth)
        return dashView
    }
    
    // 布局所有元素（核心Frame布局逻辑）
    private func layoutElements() {
        let totalIcons = iconViews.count
        let totalDashes = dashViews.count
        
        // 计算总可用宽度
        let totalWidth = bounds.width
        // 计算图标总宽度
        let totalIconWidth = iconSize.width * CGFloat(totalIcons)
        // 计算虚线总可用宽度
        let totalDashAvailableWidth = totalWidth - totalIconWidth
        
        // 计算每个虚线的宽度
        let dashWidth = totalDashes > 0 ? totalDashAvailableWidth / CGFloat(totalDashes) : 0
        
        // 布局第一个图标
        var currentX: CGFloat = 0
        if let firstIcon = iconViews.first {
            firstIcon.frame.origin = CGPoint(x: currentX, y: (bounds.height - iconSize.height) / 2)
            currentX += firstIcon.frame.width
        }
        
        // 依次布局虚线和图标
        for i in 0..<totalDashes {
            // 布局虚线
            let dashView = dashViews[i]
            dashView.frame = CGRect(
                x: currentX,
                y: (bounds.height - dashLineWidth) / 2,
                width: dashWidth,
                height: dashLineWidth
            )
            currentX += dashWidth
            
            // 布局下一个图标
            let iconView = iconViews[i + 1]
            iconView.frame.origin = CGPoint(x: currentX, y: (bounds.height - iconSize.height) / 2)
            currentX += iconView.frame.width
        }
    }
    
    // 视图尺寸变化时重新布局
    override func layoutSubviews() {
        super.layoutSubviews()
        layoutElements()
    }
    
    // 更新所有虚线样式
    private func updateDashStyles() {
        dashViews.forEach { dashView in
            dashView.dashColor = dashColor
            dashView.lineWidth = dashLineWidth
            dashView.dashLength = dashLength
            dashView.dashSpacing = dashSpacing
            // 更新虚线高度
            dashView.frame.size.height = dashLineWidth
        }
    }
    
}
