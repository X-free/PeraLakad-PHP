//
//  GradientTextLabel.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/16.
//


import UIKit

class GradientTextLabel: UILabel {
    
    /// 渐变色数组（从上到下）
    var gradientColors: [UIColor] = [.blue, .purple] {
        didSet {
            updateGradientLayer()
        }
    }
    
    // 渐变图层
    private let gradientLayer = CAGradientLayer()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        // 初始化渐变图层
        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0) // 上
        gradientLayer.endPoint = CGPoint(x: 0.5, y: 1)   // 下
        layer.addSublayer(gradientLayer)
        layer.shadowPath = UIBezierPath(rect: bounds).cgPath
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        // 更新渐变图层尺寸
        gradientLayer.frame = bounds
        updateGradientLayer()
        // 更新文字遮罩
        gradientLayer.mask = textLayer
        // 更新阴影路径（防止布局变化后阴影异常）
        layer.shadowPath = UIBezierPath(rect: bounds).cgPath
    }
    
    private func updateGradientLayer() {
        gradientLayer.colors = gradientColors.map { $0.cgColor }
    }
    
    private var textLayer: CALayer {
        let textLayer = CATextLayer()
        textLayer.string = text
        textLayer.font = font as CFTypeRef
        textLayer.fontSize = font.pointSize
        textLayer.alignmentMode = .center
        textLayer.bounds = bounds
        textLayer.position = CGPoint(x: bounds.midX, y: bounds.midY)
        textLayer.contentsScale = UIScreen.main.scale
        return textLayer
    }
    
    // 重写属性以更新布局
    override var text: String? {
        didSet {
            UIView.performWithoutAnimation {
                gradientLayer.mask = textLayer
            }
        }
    }
    
    override var font: UIFont! {
        didSet {
            gradientLayer.mask = textLayer
        }
    }
}
