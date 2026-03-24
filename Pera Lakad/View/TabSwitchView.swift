//
//  TabSwitchView.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/17.
//


import UIKit

class TabSwitchView: UIView {
    
    // 标签数据模型
    struct TabItem {
        let title: String
        let state: Int
    }
    
    // 选中标签的回调
    var didSelectTab: ((Int) -> Void)?
    
    // 标签数组
    private var tabItems: [TabItem]
    // 标签按钮数组
    private var tabButtons: [GradientButton] = []
    // 选中标签的索引
    private var selectedIndex: Int = 0 {
        didSet {
            updateTabButtonStyles()
        }
    }
    
    // 初始化方法
    init(tabItems: [TabItem], initialSelectedIndex: Int = 0) {
        self.tabItems = tabItems
        self.selectedIndex = initialSelectedIndex
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // 设置UI
    private func setupUI() {
        // 创建水平方向的StackView
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.distribution = .fillProportionally
        stackView.spacing = 4.w
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.left.top.equalTo(3.w)
            make.right.bottom.equalTo(-3.w)
        }
        
        // 为每个标签创建按钮
        for (index, item) in tabItems.enumerated() {
            let button = GradientButton()
            button.setTitle(item.title, for: .normal)
            button.titleLabel?.font = UIFont.systemFont(ofSize: 14.s)
            button.layer.cornerRadius = 8.w
            button.layer.masksToBounds = true
            button.addTarget(self, action: #selector(tabButtonTapped(_:)), for: .touchUpInside)
            button.tag = index
            stackView.addArrangedSubview(button)
            tabButtons.append(button)
        }
        
        // 初始更新按钮样式
        updateTabButtonStyles()
    }
    
    // 标签按钮点击事件
    @objc private func tabButtonTapped(_ sender: UIButton) {
        selectedIndex = sender.tag
        didSelectTab?(selectedIndex)
    }
    
    // 更新标签按钮样式
    private func updateTabButtonStyles() {
        for (index, button) in tabButtons.enumerated() {
            if index == selectedIndex {
                // 选中状态样式
                button.setTitleColor(.white, for: .normal)
                button.titleLabel?.font = .systemFont(ofSize: 16.s, weight: .bold)
                button.gradientColors = [
                    .gradientColor1,
                    .gradientColor2
                ]
            } else {
                button.setTitleColor(.lightText, for: .normal)
                button.titleLabel?.font = .systemFont(ofSize: 14.s)
                button.gradientColors = [
                    .clear,
                    .clear
                ]
            }
        }
    }
}
