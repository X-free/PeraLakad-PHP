//
//  DashedLineView.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/17.
//


import UIKit

class DashedLineView: UIView {
    
    /// 虚线颜色
    var dashColor: UIColor = .gray {
        didSet {
            updateDashLayer()
        }
    }
    
    /// 线宽
    var lineWidth: CGFloat = 1 {
        didSet {
            updateDashLayer()
        }
    }
    
    /// 线段长度
    var dashLength: CGFloat = 5 {
        didSet {
            updateDashLayer()
        }
    }
    
    /// 线段间距
    var dashSpacing: CGFloat = 3 {
        didSet {
            updateDashLayer()
        }
    }
    
    /// 虚线方向
    var direction: Direction = .horizontal {
        didSet {
            updateDashLayer()
        }
    }
    
    /// 虚线方向枚举
    enum Direction {
        case horizontal // 水平虚线
        case vertical   // 垂直虚线
    }
    
    // 绘制虚线的图层
    private let dashLayer = CAShapeLayer()
    
    // MARK: - 初始化
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupLayer()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupLayer()
    }
    
    // MARK: - 布局
    override func layoutSubviews() {
        super.layoutSubviews()
        // 更新虚线路径（视图尺寸变化时重新绘制）
        updateDashPath()
    }
    
    // MARK: - 私有方法
    private func setupLayer() {
        // 配置虚线图层基本属性
        dashLayer.fillColor = nil // 不需要填充
        dashLayer.strokeColor = dashColor.cgColor
        dashLayer.lineWidth = lineWidth
        dashLayer.lineCap = .butt // 线段端点样式（无突出）
        layer.addSublayer(dashLayer)
    }
    
    /// 更新虚线路径
    private func updateDashPath() {
        let path = UIBezierPath()
        
        switch direction {
        case .horizontal:
            // 水平虚线：从左到右
            path.move(to: CGPoint(x: 0, y: lineWidth / 2)) // 垂直居中
            path.addLine(to: CGPoint(x: bounds.width, y: lineWidth / 2))
        case .vertical:
            // 垂直虚线：从上到下
            path.move(to: CGPoint(x: lineWidth / 2, y: 0)) // 水平居中
            path.addLine(to: CGPoint(x: lineWidth / 2, y: bounds.height))
        }
        
        dashLayer.path = path.cgPath
    }
    
    /// 更新虚线样式（颜色、线宽、线段长度和间距）
    private func updateDashLayer() {
        dashLayer.strokeColor = dashColor.cgColor
        dashLayer.lineWidth = lineWidth
        // 设置线段长度和间距（数组元素交替表示线段长度和间距）
        dashLayer.lineDashPattern = [dashLength, dashSpacing] as [NSNumber]
        // 重新绘制路径
        updateDashPath()
    }
}