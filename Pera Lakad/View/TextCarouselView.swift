//
//  TextCarouselView.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/16.
//


import UIKit

class TextCarouselView: UIView {
    
    // MARK: - 配置属性
    /// 轮播文字数组
    var textList: [String] = [] {
        didSet {
            currentIndex = 0
            updateLabelsText()
            startTimer()
        }
    }
    
    /// 轮播间隔时间（默认3秒）
    var interval: TimeInterval = 3.0
    
    /// 动画时长（默认0.5秒）
    var animationDuration: TimeInterval = 0.5
    
    /// 文字字体
    var textFont: UIFont = .systemFont(ofSize: 16) {
        didSet {
            topLabel.font = textFont
            bottomLabel.font = textFont
        }
    }
    
    /// 文字颜色
    var textColor: UIColor = .black {
        didSet {
            topLabel.textColor = textColor
            bottomLabel.textColor = textColor
        }
    }
    
    /// 文字对齐方式
    var textAlignment: NSTextAlignment = .left {
        didSet {
            topLabel.textAlignment = textAlignment
            bottomLabel.textAlignment = textAlignment
        }
    }
    
    // MARK: - 私有属性
    private let topLabel = UILabel()
    private let bottomLabel = UILabel()
    var currentIndex = 0
    private var timer: Timer?
    
    // MARK: - 初始化
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    deinit {
        timer?.invalidate()
    }
    
    // MARK: - UI设置
    private func setupUI() {
        // 限制轮播区域高度（取标签高度）
        clipsToBounds = true
        
        // 配置标签
        [topLabel, bottomLabel].forEach { label in
            label.numberOfLines = 1
            label.font = textFont
            label.textColor = textColor
            label.textAlignment = textAlignment
            addSubview(label)
            
            label.snp.makeConstraints { make in
                make.left.right.equalToSuperview()
                make.height.equalToSuperview()
            }
        }
    }
    
    // MARK: - 轮播逻辑
    /// 更新标签文字
    private func updateLabelsText() {
        guard !textList.isEmpty else {
            topLabel.text = nil
            bottomLabel.text = nil
            return
        }
        
        // 设置当前和下一个文字
        topLabel.text = textList[currentIndex]
        let nextIndex = (currentIndex + 1) % textList.count
        bottomLabel.text = textList[nextIndex]
        
        // 初始位置：topLabel在可视区域，bottomLabel在下方
        topLabel.transform = .identity
        bottomLabel.transform = CGAffineTransform(translationX: 0, y: bounds.height)
    }
    
    /// 开始轮播动画
    func startAnimation() {
        guard textList.count > 1 else { return }
        
        UIView.animate(withDuration: animationDuration, animations: {
            // 上移动画
            self.topLabel.transform = CGAffineTransform(translationX: 0, y: -self.bounds.height)
            self.bottomLabel.transform = .identity
        }) { [weak self] _ in
            guard let self = self else { return }
            // 更新索引
            self.currentIndex = (self.currentIndex + 1) % self.textList.count
            // 重置位置，准备下一次动画
            self.updateLabelsText()
        }
    }
    
    private func resetTimer() {
        if textList.count > 1 {
            startTimer()
        }
    }
    
    @objc private func timerAction() {
        startAnimation()
    }
    
    // MARK: - 外部控制方法
    func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    // MARK: - 计时器管理
    func startTimer() {
        if textList.count <= 0 {
            stopTimer()
            return
        }
        stopTimer()
        timer = Timer.scheduledTimer(
            timeInterval: interval,
            target: self,
            selector: #selector(timerAction),
            userInfo: nil,
            repeats: true
        )
        // 添加到RunLoop，确保滑动时不暂停
        RunLoop.main.add(timer!, forMode: .common)
    }
}
