//
//  SettingViewController.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/16.
//

import UIKit

class SettingViewController: BaseViewController {

    let dataList = [
        MineModel(icon: "ic_version", title: "Versions"),
        MineModel(icon: "ic_goout", title: "Go out"),
        MineModel(icon: "ic_deregister", title: "Deregister account"),
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI() {
        title = "Set Up"
        navView.backgroundColor = .bgColor
        
        let item1 = buildItem(index: 0)
        contentView.addSubview(item1)
        item1.snp.makeConstraints { make in
            make.top.equalTo(30.w)
            make.left.equalTo(20.w)
            make.right.equalTo(-20.w)
        }
        
        let item2 = buildItem(index: 1)
        contentView.addSubview(item2)
        item2.snp.makeConstraints { make in
            make.top.equalTo(item1.snp.bottom).offset(15.w)
            make.left.equalTo(20.w)
            make.right.equalTo(-20.w)
        }
        
        let item3 = buildItem(index: 2)
        item3.alpha = 0.3
        contentView.addSubview(item3)
        item3.snp.makeConstraints { make in
            make.top.equalTo(item2.snp.bottom).offset(15.w)
            make.left.equalTo(20.w)
            make.right.equalTo(-20.w)
            make.bottom.lessThanOrEqualTo(-800)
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
            make.left.top.equalTo(8.w)
            make.bottom.equalTo(-8.w)
            make.width.height.equalTo(48.w)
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
            ProgressHUD.shared.showToast("Version: " + appVersion)
        } else if index == 1 {
            let alert = UIAlertController(title: "Title", message: "Are you sure you want to log out of your account?", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { action in
                NetworkManager.shared.get(path: "/ppl/fulfill", parameters: [
                    "azure": confusionString,
                    "dragon": confusionString
                ]) { (result: ZBHttpResult<BaseModel>?, error: Error?) in
                    if let result = result, result.yu == "0" {
                        ProgressHUD.shared.showToast(result.lan)
                        UserManager.shared.clearUserInfo()
                        NetworkManager.shared.updateSessionId(nil)
                        
                        let app: AppDelegate = UIApplication.shared.delegate as! AppDelegate
                        app.window?.rootViewController = LoginViewController()
                        app.window?.makeKeyAndVisible()
                    }
                }
            }))
            present(alert)
        } else if index == 2 {
            AccountDialog.show {
                NetworkManager.shared.get(path: "/ppl/fulfill", parameters: [
                    "emperors": confusionString,
                ]) { (result: ZBHttpResult<BaseModel>?, error: Error?) in
                    if let result = result, result.yu == "0" {
                        ProgressHUD.shared.showToast(result.lan)
                        UserManager.shared.clearUserInfo()
                        NetworkManager.shared.updateSessionId(nil)
                        
                        let app: AppDelegate = UIApplication.shared.delegate as! AppDelegate
                        app.window?.rootViewController = LoginViewController()
                        app.window?.makeKeyAndVisible()
                    }
                }
            } confirmTap: {
                
            }

        }
    }

}
