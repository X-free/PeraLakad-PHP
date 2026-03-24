//
//  view+shadow.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/17.
//

import UIKit

// 关联对象的key
private var cornerRadiiKey: UInt8 = 0

extension UIView {
    func setShadow(x: CGFloat,
                   y: CGFloat,
                   blurRadius: CGFloat,
                   color: UIColor) {
        layer.shadowColor = color.cgColor
        layer.shadowOffset = CGSize(width: x, height: y)
        layer.shadowRadius = blurRadius
        layer.shadowOpacity = 1
        layer.masksToBounds = false
    }
    
    func setCornerRadius(for corners: UIRectCorner, radius: CGFloat) {
        // 创建圆角路径
        let maskPath = UIBezierPath(
            roundedRect: bounds,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        
        // 创建遮罩图层
        let maskLayer = CAShapeLayer()
        maskLayer.path = maskPath.cgPath
        maskLayer.frame = bounds
        
        // 应用遮罩
        layer.mask = maskLayer
    }
    
    // 存储圆角参数的结构体
    private struct CornerRadii {
        let topLeft: CGFloat
        let topRight: CGFloat
        let bottomLeft: CGFloat
        let bottomRight: CGFloat
    }
    
    
    
    
    func setCornerRadii(
        topLeft: CGFloat,
        topRight: CGFloat,
        bottomLeft: CGFloat,
        bottomRight: CGFloat
    ) {
        // 移除之前的遮罩和观察者（如果有）
        layer.mask = nil
        
        // 创建自定义圆角路径
        let path = UIBezierPath()
        let bounds = self.bounds
        
        // 顶部左边起点（考虑左上角圆角）
        let topLeftStart = CGPoint(x: bounds.minX + topLeft, y: bounds.minY)
        // 顶部右边终点（考虑右上角圆角）
        let topRightEnd = CGPoint(x: bounds.maxX - topRight, y: bounds.minY)
        // 底部右边终点（考虑右下角圆角）
        let bottomRightEnd = CGPoint(x: bounds.maxX - bottomRight, y: bounds.maxY)
        // 底部左边终点（考虑左下角圆角）
        let bottomLeftEnd = CGPoint(x: bounds.minX + bottomLeft, y: bounds.maxY)
        
        // 起点：左上角圆角的终点
        path.move(to: topLeftStart)
        
        // 顶部直线（左上角到右上角）
        path.addLine(to: topRightEnd)
        
        // 右上角圆角
        path.addArc(
            withCenter: CGPoint(x: bounds.maxX - topRight, y: bounds.minY + topRight),
            radius: topRight,
            startAngle: 3 * .pi / 2,
            endAngle: 0,
            clockwise: true
        )
        
        // 右边直线（右上角到右下角）
        path.addLine(to: CGPoint(x: bounds.maxX, y: bounds.maxY - bottomRight))
        
        // 右下角圆角
        path.addArc(
            withCenter: CGPoint(x: bounds.maxX - bottomRight, y: bounds.maxY - bottomRight),
            radius: bottomRight,
            startAngle: 0,
            endAngle: .pi / 2,
            clockwise: true
        )
        
        // 底部直线（右下角到左下角）
        path.addLine(to: bottomLeftEnd)
        
        // 左下角圆角
        path.addArc(
            withCenter: CGPoint(x: bounds.minX + bottomLeft, y: bounds.maxY - bottomLeft),
            radius: bottomLeft,
            startAngle: .pi / 2,
            endAngle: .pi,
            clockwise: true
        )
        
        // 左边直线（左下角到左上角）
        path.addLine(to: CGPoint(x: bounds.minX, y: bounds.minY + topLeft))
        
        // 左上角圆角
        path.addArc(
            withCenter: CGPoint(x: bounds.minX + topLeft, y: bounds.minY + topLeft),
            radius: topLeft,
            startAngle: .pi,
            endAngle: 3 * .pi / 2,
            clockwise: true
        )
        
        // 闭合路径
        path.close()
        
        // 创建遮罩图层
        let maskLayer = CAShapeLayer()
        maskLayer.path = path.cgPath
        maskLayer.frame = bounds
        layer.mask = maskLayer
        
        // 保存圆角参数用于布局更新
        let radii = CornerRadii(
            topLeft: topLeft,
            topRight: topRight,
            bottomLeft: bottomLeft,
            bottomRight: bottomRight
        )
        objc_setAssociatedObject(self, &cornerRadiiKey, radii, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        
    }
    
}
