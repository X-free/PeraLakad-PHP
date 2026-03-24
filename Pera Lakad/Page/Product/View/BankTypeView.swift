//
//  AuthHeader.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/17.
//

import UIKit

typealias BankTypeTap = (_ index: Int) -> ()

class BankTypeView: UIView {
    
    private let spaceSize: CGSize = CGSize(width: 11.w, height: 29.w)
    
    private var btnViews: [GradientButton] = []
    var spaceViews: [UIView] = []
    
    var onTap: BankTypeTap?
    
    var index: Int = 0 {
        didSet {
            for i in 0..<btnViews.count {
                let btn = btnViews[i]
                if i == index {
                    btn.setTitleColor(.white, for: .normal)
                    btn.titleLabel?.font = .systemFont(ofSize: 16.s, weight: .medium)
                    btn.gradientColors = [
                        .gradientColor1,
                        .gradientColor2
                    ]
                } else {
                    btn.setTitleColor(.lightText, for: .normal)
                    btn.titleLabel?.font = .systemFont(ofSize: 12.s)
                    btn.gradientColors = [
                        UIColor(hexString: "#EEEEEE"),
                        UIColor(hexString: "#EEEEEE")
                    ]
                }
            }
        }
    }
    
    // 初始化
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .clear
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // 通过图标数组设置图标
    func setBtnTitles(_ titls: [String?]) {
        guard !titls.isEmpty else { return }
        
        // 清除现有视图
        btnViews.forEach { $0.removeFromSuperview() }
        spaceViews.forEach { $0.removeFromSuperview() }
        btnViews.removeAll()
        spaceViews.removeAll()
        
        for i in 0..<titls.count {
            let btn = createBtn(title: titls[i], index: i)
            btnViews.append(btn)
            addSubview(btn)
            
            // 创建space（最后一个图标后不添加）
            if i != titls.count - 1 {
                let spaceView = createSpaceView()
                spaceViews.append(spaceView)
                addSubview(spaceView)
            }
        }
        
        // 布局所有元素
        layoutElements()
    }
    
    // 创建单个按钮
    private func createBtn(title: String?, index: Int) -> GradientButton {
        let btn = GradientButton()
        btn.setTitle(title, for: .normal)
        btn.setTitleColor(.lightText, for: .normal)
        btn.titleLabel?.font = .systemFont(ofSize: 12.s)
        btn.gradientColors = [
            UIColor(hexString: "#EEEEEE"),
            UIColor(hexString: "#EEEEEE")
        ]
        btn.layer.cornerRadius = 8.w
        btn.layer.masksToBounds = true
        btn.frame = CGRect(x: 0, y: 0, width: 0, height: spaceSize.height)
        btn.addTarget(self, action: #selector(btnClick(_:)), for: .touchUpInside)
        btn.tag = index
        return btn
    }
    
    @objc func btnClick(_ btn: GradientButton) {
        onTap?(btn.tag)
    }
    
    // 创建虚线视图
    private func createSpaceView() -> UIView {
        let view = UIView()
        view.frame = CGRect(x: 0, y: 0, width: spaceSize.width, height: spaceSize.height)
        let line = UIView()
        line.frame = CGRectMake(spaceSize.width/2.0 - 5.5/2.0, spaceSize.height/2.0 - 1/2.0, 5.5, 1)
        line.backgroundColor = .black
        view.addSubview(line)
        return view
    }
    
    // 布局所有元素（核心Frame布局逻辑）
    private func layoutElements() {
        let totalBtns = btnViews.count
        let totalSpaces = spaceViews.count
        
        // 计算总可用宽度
        let totalWidth = bounds.width

        let totalSpaceWidth = spaceSize.width * CGFloat(totalSpaces)
        
        // 计算按钮总可用宽度
        let totalBtnWidth = totalWidth - totalSpaceWidth
        
        // 计算每个按钮的宽度
        let btnWidth = totalBtns > 0 ? totalBtnWidth/CGFloat(totalBtns) : 0
        
        // 布局第一个按钮
        var currentX: CGFloat = 0
        if let firstBtn = btnViews.first {
            firstBtn.frame = CGRect(x: currentX, y: (bounds.height - spaceSize.height) / 2, width: btnWidth, height: spaceSize.height)
            currentX += btnWidth
        }
        
        // 依次布局space和按钮
        for i in 0..<totalSpaces {
            // 布局虚线
            let spaceView = spaceViews[i]
            spaceView.frame = CGRect(
                x: currentX,
                y: (bounds.height - spaceSize.height) / 2,
                width: spaceSize.width,
                height: spaceSize.height
            )
            currentX += spaceSize.width
            
            // 布局按钮
            let btn = btnViews[i + 1]
            btn.frame = CGRect(x: currentX, y: (bounds.height - spaceSize.height) / 2, width: btnWidth, height: spaceSize.height)
            currentX += btnWidth
        }
    }
    
    // 视图尺寸变化时重新布局
    override func layoutSubviews() {
        super.layoutSubviews()
        layoutElements()
    }
    
}
