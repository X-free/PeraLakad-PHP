//
//  MineViewController.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/14.
//

import UIKit

class MineModel {
    var icon:String
    var title:String
    
    init(icon: String, title: String) {
        self.icon = icon
        self.title = title
    }
}

class MineViewController: BaseViewController {
    let dataList = [
        MineModel(icon: "ic_order", title: "Order"),
        MineModel(icon: "ic_service", title: "Online service"),
        MineModel(icon: "ic_privacy", title: "Privacy Policy"),
        MineModel(icon: "ic_setting", title: "Setting Center"),
    ]
    
    
    let numberView = UIView()
    let numberLayer = CAGradientLayer()
    let numberLab = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        
        numberLab.text = maskString(UserManager.shared.mobile)
    }
    
    func maskString(_ original: String) -> String {
        // 检查字符串是否为10位数字
        guard original.count == 10, original.allSatisfy({ $0.isNumber }) else {
            return original // 不符合条件则返回原字符串
        }
        
        var characters = Array(original)
        // 替换第3到第6个字符（注意：数组索引从0开始）
        for i in 2...5 {
            characters[i] = "*"
        }
        
        return String(characters)
    }
    
    func setupUI() {
        navView.isHidden = true
        isDarkStatusBar = false
        
        let bgImg = UIImageView()
        bgImg.image = UIImage(named: "bg_mine")
        view.addSubview(bgImg)
        bgImg.snp.makeConstraints { make in
            make.left.top.right.equalToSuperview()
        }
        view.sendSubviewToBack(bgImg)
        
        scrollView.snp.remakeConstraints { make in
            make.left.top.right.equalToSuperview()
            make.bottom.equalTo(-ScreenUtils.tabBarTotalHeight)
        }
        
        contentView.snp.remakeConstraints { make in
            make.edges.equalTo(scrollView)
            make.width.equalTo(scrollView)
            make.height.greaterThanOrEqualTo(ScreenUtils.screenHeight - ScreenUtils.tabBarTotalHeight)
        }
        
        let avatarImg = UIImageView()
        avatarImg.image = UIImage(named: "ic_avatar")
        contentView.addSubview(avatarImg)
        avatarImg.snp.makeConstraints { make in
            make.top.equalTo(90.w)
            make.centerX.equalToSuperview()
            make.width.height.equalTo(170.w)
        }
        
        numberView.layer.cornerRadius = 23.w
        numberView.layer.masksToBounds = true
        contentView.addSubview(numberView)
        numberView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.height.equalTo(46.w)
            make.top.equalTo(avatarImg.snp.bottom).offset(15.w)
        }
        
        numberLayer.frame = CGRectMake(0, 0, ScreenUtils.screenWidth, ScreenUtils.screenHeight)
        numberLayer.colors = [
                    UIColor.primary.cgColor,
                    UIColor.white.cgColor
                ]
        numberLayer.startPoint = CGPoint(x: 0.5, y: 0)
        numberLayer.endPoint = CGPoint(x: 0.5, y: 0.5)
        numberView.layer.insertSublayer(numberLayer, at: 0)
        
        numberLab.text = ""
        numberLab.font = .systemFont(ofSize: 24.s, weight: .bold)
        numberLab.textAlignment = .center
        numberLab.textColor = .white
        numberView.addSubview(numberLab)
        numberLab.snp.makeConstraints { make in
            make.left.equalTo(24.w)
            make.right.equalTo(-24.w)
            make.top.bottom.equalToSuperview()
        }
        
        let item1 = buildItem(index: 0)
        contentView.addSubview(item1)
        item1.snp.makeConstraints { make in
            make.top.equalTo(numberView.snp.bottom).offset(25.w)
            make.left.equalTo(25.w)
            make.right.equalTo(-25.w)
        }
        
        let item2 = buildItem(index: 1)
        contentView.addSubview(item2)
        item2.snp.makeConstraints { make in
            make.top.equalTo(item1.snp.bottom).offset(15.w)
            make.left.equalTo(25.w)
            make.right.equalTo(-25.w)
        }
        
        let item3 = buildItem(index: 2)
        contentView.addSubview(item3)
        item3.snp.makeConstraints { make in
            make.top.equalTo(item2.snp.bottom).offset(15.w)
            make.left.equalTo(25.w)
            make.right.equalTo(-25.w)
        }
        
        let item4 = buildItem(index: 3)
        contentView.addSubview(item4)
        item4.snp.makeConstraints { make in
            make.top.equalTo(item3.snp.bottom).offset(15.w)
            make.left.equalTo(25.w)
            make.right.equalTo(-25.w)
            make.bottom.lessThanOrEqualTo(0)
        }
    }
    
    func buildItem(index: Int) -> UIView {
        let model: MineModel = dataList[index]
        
        let bgView = UIView()
        bgView.backgroundColor = .white
        bgView.layer.masksToBounds = true
        bgView.layer.cornerRadius = 20.w
        
        let iconImg = UIImageView()
        iconImg.image = UIImage(named: model.icon)
        bgView.addSubview(iconImg)
        iconImg.snp.makeConstraints { make in
            make.left.top.equalTo(15.w)
            make.bottom.equalTo(-15.w)
            make.width.height.equalTo(40.w)
        }
        
        let textLab = UILabel()
        textLab.text = model.title
        textLab.font = .systemFont(ofSize: 14.s)
        bgView.addSubview(textLab)
        textLab.snp.makeConstraints { make in
            make.left.equalTo(iconImg.snp.right).offset(15.w)
            make.centerY.equalToSuperview()
        }
        
        let goImg = UIImageView()
        goImg.image = UIImage(named: "ic_go")
        bgView.addSubview(goImg)
        goImg.snp.makeConstraints { make in
            make.right.equalTo(-15.w)
            make.centerY.equalToSuperview()
            make.width.equalTo(16.w)
            make.height.equalTo(14.w)
        }
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(tapClick(_:)))
        bgView.isUserInteractionEnabled = true
        bgView.addGestureRecognizer(tap)
        bgView.tag = index
        return bgView
    }
    
    @objc func tapClick(_ tap: UIGestureRecognizer) {
        let index = tap.view?.tag ?? 0
        print(index)
        if index == 0 {
            let app: AppDelegate = UIApplication.shared.delegate as! AppDelegate
            let tabbar = app.window?.rootViewController as? MainTabBarController
            tabbar?.selectedIndex = 1
        } else if index == 1 {
            let webVC = WebViewController()
            webVC.url = encoding(url: addCommomParams(onlineService))
            navigationController?.pushViewController(webVC, animated: true)
        } else if index == 2 {
            let webVC = WebViewController()
            webVC.url = encoding(url: addCommomParams(privacyUrl))
            navigationController?.pushViewController(webVC, animated: true)
        } else if index == 3 {
            navigationController?.pushViewController(SettingViewController(), animated: true)
        }
    }

}
