//
//  GradientView 2.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/17.
//


//
//  GradientBackgroundView.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/16.
//


import UIKit

/// 支持渐变背景色的视图
class GradientButton: UIButton {
    
    /// 渐变颜色数组（至少需要两种颜色）
    var gradientColors: [UIColor] = [.clear, .clear] {
        didSet {
            updateGradientLayer()
        }
    }
    
    /// 渐变方向（默认从左到右）
    var gradientDirection: GradientDirection = .topToBottom {
        didSet {
            updateGradientPoints()
        }
    }
    
    /// 渐变位置（0~1之间的数值数组，控制颜色变化的位置，默认自动分配）
    var gradientLocations: [NSNumber]? {
        didSet {
            gradientLayer.locations = gradientLocations
        }
    }
    
    /// 渐变图层
    private let gradientLayer = CAGradientLayer()
    
    /// 渐变方向枚举
    enum GradientDirection {
        case topToBottom      // 从上到下
        case bottomToTop      // 从下到上
        case leftToRight      // 从左到右
        case rightToLeft      // 从右到左
        case topLeftToBottomRight // 左上到右下
        case topRightToBottomLeft // 右上到左下
        case custom(start: CGPoint, end: CGPoint) // 自定义方向
    }
    
    // MARK: - 初始化
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupGradientLayer()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupGradientLayer()
    }
    
    // MARK: - 布局
    override func layoutSubviews() {
        super.layoutSubviews()
        // 确保渐变图层尺寸与视图一致
        gradientLayer.frame = bounds
    }
    
    // MARK: - 私有方法
    private func setupGradientLayer() {
        // 将渐变图层添加到最底层
        layer.insertSublayer(gradientLayer, at: 0)
        // 初始设置渐变方向
        updateGradientPoints()
    }
    
    /// 更新渐变方向（起点和终点）
    private func updateGradientPoints() {
        switch gradientDirection {
        case .topToBottom:
            gradientLayer.startPoint = CGPoint(x: 0.5, y: 0)
            gradientLayer.endPoint = CGPoint(x: 0.5, y: 1)
        case .bottomToTop:
            gradientLayer.startPoint = CGPoint(x: 0.5, y: 1)
            gradientLayer.endPoint = CGPoint(x: 0.5, y: 0)
        case .leftToRight:
            gradientLayer.startPoint = CGPoint(x: 0, y: 0.5)
            gradientLayer.endPoint = CGPoint(x: 1, y: 0.5)
        case .rightToLeft:
            gradientLayer.startPoint = CGPoint(x: 1, y: 0.5)
            gradientLayer.endPoint = CGPoint(x: 0, y: 0.5)
        case .topLeftToBottomRight:
            gradientLayer.startPoint = CGPoint(x: 0, y: 0)
            gradientLayer.endPoint = CGPoint(x: 1, y: 1)
        case .topRightToBottomLeft:
            gradientLayer.startPoint = CGPoint(x: 1, y: 0)
            gradientLayer.endPoint = CGPoint(x: 0, y: 1)
        case .custom(let start, let end):
            gradientLayer.startPoint = start
            gradientLayer.endPoint = end
        }
    }
    
    /// 更新渐变颜色
    private func updateGradientLayer() {
        // 转换为CGColor数组
        gradientLayer.colors = gradientColors.map { $0.cgColor }
    }
    
    // MARK: - 便捷初始化方法
    convenience init(colors: [UIColor], direction: GradientDirection) {
        self.init(frame: .zero)
        self.gradientColors = colors
        self.gradientDirection = direction
    }
}
