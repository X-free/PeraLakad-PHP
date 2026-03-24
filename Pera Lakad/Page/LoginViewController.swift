//
//  LoginViewController.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/14.
//

import UIKit
import FBSDKCoreKit

let maxSecond = 60

class LoginViewController: BaseViewController {
    
    var mobileTF:ZBTextField!
    var codeTF: ZBTextField!
    var codeBtn: UIButton!
    
    var agreeBtn: UIButton!
    
    var timer: Timer?
    
    var second: Int = maxSecond
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        
        mobileTF.text = UserManager.shared.mobile
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            self.getIDFA()
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        stopTimer()
    }
    
    func getIDFA() {
        IDFAPermissionManager.shared.requestIDFAPermission { isAuthorized in
            
            UserDefaults.standard.setValue(CommonParamsInterceptor.shared.idfa, forKey: kIdfa)
            UserDefaults.standard.synchronize()
            self.getGoogleMarketInfo()
        }
    }
    
    func getGoogleMarketInfo() {
        debugPrint("CommonParamsInterceptor.shared.idfa == \(CommonParamsInterceptor.shared.idfa)")
        NetworkManager.shared.post(path: "/ppl/directly", parameters: [
            "illuminating": CommonParamsInterceptor.shared.deviceInfo.idfv,
            "shone": CommonParamsInterceptor.shared.idfa,
            "brilliantly": confusionString
        ], showLoading: false, showError: false) { (result: ZBHttpResult<AppConfigModel>?, error: Error?) in
            if let result = result, result.yu == "0" {
                Settings.shared.appID = result.concerned?.tipped?.flower
                Settings.shared.clientToken = result.concerned?.tipped?.raging
                Settings.shared.displayName = result.concerned?.tipped?.brain
                Settings.shared.appURLSchemeSuffix = result.concerned?.tipped?.thief
                ApplicationDelegate.shared.application(UIApplication.shared, didFinishLaunchingWithOptions: nil)
            }
        }
    }
    
    func setupUI() {
        navView.isHidden = true
        isDarkStatusBar = false
        view.backgroundColor = .white
        
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = CGRectMake(0, 0, ScreenUtils.screenWidth, ScreenUtils.screenHeight)
        gradientLayer.colors = [
            UIColor.primary.cgColor,
            UIColor.white.cgColor
        ]
        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0)
        gradientLayer.endPoint = CGPoint(x: 0.5, y: 0.5)
        view.layer.insertSublayer(gradientLayer, at: 0)
        
        let bottomView = UIView()
        bottomView.backgroundColor = .primary
        bottomView.layer.cornerRadius = 19.w
        bottomView.layer.masksToBounds = true
        view.addSubview(bottomView)
        bottomView.snp.makeConstraints { make in
            make.bottom.equalTo(-ScreenUtils.safeAreaBottom - 22.w)
            make.centerX.equalToSuperview()
            make.height.equalTo(38.w)
        }
        
        agreeBtn = UIButton()
        agreeBtn.setImage(UIImage(named: "ic_selected"), for: .selected)
        agreeBtn.setImage(UIImage(named: "ic_select"), for: .normal)
        agreeBtn.isSelected = true
        agreeBtn.setTitle(" By logging in, you agree to the", for: .normal)
        agreeBtn.setTitleColor(.white, for: .normal)
        agreeBtn.setTitleColor(.white, for: .selected)
        agreeBtn.titleLabel?.font = .systemFont(ofSize: 12.s)
        agreeBtn.addTarget(self, action: #selector(agreeBtnClick), for: .touchUpInside)
        bottomView.addSubview(agreeBtn)
        agreeBtn.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(10.w)
        }
        
        let privacyBtn = UIButton()
        privacyBtn.setTitle(" Privacy Agreement", for: .normal)
        privacyBtn.setTitleColor(.white, for: .normal)
        privacyBtn.titleLabel?.font = .systemFont(ofSize: 12.s, weight: .bold)
        privacyBtn.addTarget(self, action: #selector(privacyBtnClick), for: .touchUpInside)
        bottomView.addSubview(privacyBtn)
        privacyBtn.snp.makeConstraints { make in
            make.left.equalTo(agreeBtn.snp.right)
            make.right.equalTo(-10.w)
            make.centerY.equalToSuperview()
        }
        agreeBtn.setNeedsLayout()
        agreeBtn.layoutIfNeeded()
        privacyBtn.setNeedsLayout()
        privacyBtn.layoutIfNeeded()
        
        scrollView.snp.remakeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.bottom.equalTo(bottomView.snp.top).offset(-8.w)
        }
        
        contentView.snp.remakeConstraints { make in
            make.edges.equalTo(scrollView)
            make.width.equalTo(scrollView)
            make.height.greaterThanOrEqualTo(ScreenUtils.screenHeight - ScreenUtils.safeAreaBottom - 60.w)
        }
        
        let logoImg = UIImageView()
        logoImg.image = UIImage(named: "login_ic")
        contentView.addSubview(logoImg)
        logoImg.snp.makeConstraints { make in
            make.top.equalTo(67.w)
            make.centerX.equalToSuperview()
            make.width.equalTo(258.w)
            make.height.equalTo(151.w)
        }
        
        let bgView = UIView()
        bgView.backgroundColor = .white
        bgView.layer.masksToBounds = true
        bgView.layer.cornerRadius = 20.w
        contentView.addSubview(bgView)
        bgView.snp.makeConstraints { make in
            make.top.equalTo(logoImg.snp.bottom)
            make.left.equalTo(25.w)
            make.right.equalTo(-25.w)
            make.bottom.lessThanOrEqualTo(0)
        }
        
        let titleLab = UILabel()
        titleLab.text = "Welcome to log in"
        titleLab.textColor = .mainText
        titleLab.font = .systemFont(ofSize: 24.s, weight: .bold)
        titleLab.textAlignment = .center
        titleLab.lineBreakMode = .byWordWrapping
        titleLab.numberOfLines = 0
        titleLab.sizeToFit()
        bgView.addSubview(titleLab)
        titleLab.snp.makeConstraints { make in
            make.top.equalTo(22.w)
            make.centerX.equalToSuperview()
        }
        
        let leftImage = UIImageView()
        leftImage.image = UIImage(named: "login_left")
        bgView.addSubview(leftImage)
        leftImage.snp.makeConstraints { make in
            make.right.equalTo(titleLab.snp.left).offset(-8.w)
            make.width.equalTo(30.w)
            make.height.equalTo(10.w)
            make.centerY.equalTo(titleLab.snp.centerY)
        }
        
        let rightImage = UIImageView()
        rightImage.image = UIImage(named: "login_right")
        bgView.addSubview(rightImage)
        rightImage.snp.makeConstraints { make in
            make.left.equalTo(titleLab.snp.right).offset(8.w)
            make.width.equalTo(30.w)
            make.height.equalTo(10.w)
            make.centerY.equalTo(titleLab.snp.centerY)
        }
        
        mobileTF = ZBTextField()
        mobileTF.placeholder = "Enter your number"
        mobileTF.backgroundColor = UIColor(hexString: "#F2F6F7")
        mobileTF.layer.cornerRadius = 8.w
        mobileTF.layer.masksToBounds = true
        mobileTF.keyboardType = .numberPad
        bgView.addSubview(mobileTF)
        mobileTF.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.centerX.equalToSuperview()
            make.height.equalTo(50.w)
            make.top.equalTo(titleLab.snp.bottom).offset(22.w)
        }
        let mobileView = UIView()
        mobileView.translatesAutoresizingMaskIntoConstraints = false
        mobileView.setContentHuggingPriority(.required, for: .horizontal)
        mobileView.setContentCompressionResistancePriority(.required, for: .horizontal)
        
        let mobileLab = UILabel()
        mobileLab.text = "+63"
        mobileLab.textColor = .primary
        mobileLab.font = .systemFont(ofSize: 14.s)
        mobileView.addSubview(mobileLab)
        mobileLab.snp.makeConstraints { make in
            make.right.equalTo(-15.w)
            make.left.equalTo(15.w)
            make.top.bottom.equalToSuperview()
        }
        mobileTF.rightView = mobileView
        mobileTF.rightViewMode = .always
        
        codeTF = ZBTextField()
        codeTF.placeholder = "Verification Code"
        codeTF.backgroundColor = UIColor(hexString: "#F2F6F7")
        codeTF.layer.cornerRadius = 8.w
        codeTF.layer.masksToBounds = true
        codeTF.keyboardType = .numberPad
        
        bgView.addSubview(codeTF)
        codeTF.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.centerX.equalToSuperview()
            make.height.equalTo(50.w)
            make.top.equalTo(mobileTF.snp.bottom).offset(15.w)
        }
        //        let codeView = UIView()
        
        codeBtn = UIButton()
        codeBtn.setTitle("Send Code", for: .normal)
        codeBtn.setTitle("59s", for: .disabled)
        codeBtn.setTitleColor(.white, for: .normal)
        codeBtn.setTitleColor(.white, for: .normal)
        codeBtn.titleLabel?.font = .systemFont(ofSize: 12.s)
        codeBtn.backgroundColor = .black
        codeBtn.layer.masksToBounds = true
        codeBtn.layer.cornerRadius = 14.w
        //        codeBtn.contentEdgeInsets = UIEdgeInsets(top: 0, left: 10.w, bottom: 0, right: 10.w)
        codeBtn.addTarget(self, action: #selector(codeBtnClick), for: .touchUpInside)
        //        codeView.addSubview(codeBtn)
        bgView.addSubview(codeBtn)
        codeBtn.snp.makeConstraints { make in
            make.right.equalTo(-30.w)
            make.centerY.equalTo(codeTF)
            make.height.equalTo(28.w)
            make.width.equalTo(80.w)
        }
        //        codeTF.rightView = codeView
        //        codeTF.rightViewMode = .always
        
        let loginBtn = UIButton()
        loginBtn.setTitle("Enter", for: .normal)
        loginBtn.setTitleColor(.white, for: .normal)
        loginBtn.titleLabel?.font = .systemFont(ofSize: 16.s, weight: .bold)
        loginBtn.layer.masksToBounds = true
        loginBtn.layer.cornerRadius = 8.w
        loginBtn.addTarget(self, action: #selector(loginBtnClick), for: .touchUpInside)
        bgView.addSubview(loginBtn)
        loginBtn.snp.makeConstraints { make in
            make.top.equalTo(codeTF.snp.bottom).offset(30.w)
            make.centerX.equalToSuperview()
            make.left.equalTo(15.w)
            make.height.equalTo(45.w)
            make.bottom.equalTo(-125.w)
        }
        
        loginBtn.setNeedsLayout()
        loginBtn.layoutIfNeeded()
        
        let btnLayer = CAGradientLayer()
        btnLayer.frame = loginBtn.bounds
        btnLayer.colors = [
            UIColor(hexString: "#FEAC02").cgColor,
            UIColor(hexString: "#FD5902").cgColor
        ]
        btnLayer.startPoint = CGPoint(x: 0.5, y: 0)
        btnLayer.endPoint = CGPoint(x: 0.5, y: 1)
        loginBtn.layer.insertSublayer(btnLayer, at: 0)
    }
    
    func startTimer() {
        stopTimer()
        timer = Timer.scheduledTimer(
            timeInterval: 1,
            target: self,
            selector: #selector(timerAction),
            userInfo: nil,
            repeats: true
        )
        // 添加到RunLoop，确保滑动时不暂停
        RunLoop.main.add(timer!, forMode: .common)
    }
    
    func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    @objc func timerAction() {
        if second > 0 {
            second -= 1
            codeBtn.setTitle("\(second)", for: .disabled)
            codeBtn.backgroundColor = .black.withAlphaComponent(0.5)
            codeBtn.isEnabled = false
        } else {
            second = maxSecond
            codeBtn.setTitle("Send Code", for: .normal)
            codeBtn.backgroundColor = .black
            codeBtn.isEnabled = true
            stopTimer()
        }
    }
    
    @objc func privacyBtnClick() {
        let vc = WebViewController()
        vc.url = encoding(url: addCommomParams(privacyUrl))
        present(vc)
    }
    
    @objc func agreeBtnClick() {
        agreeBtn.isSelected = !agreeBtn.isSelected
    }
    
    @objc func codeBtnClick() {
        if !agreeBtn.isSelected {
            ProgressHUD.shared.showToast("Please agree to the Privacy policy first")
            return
        }
        getIDFA()
        UserDefaults.standard.setValue("\(Date().timeIntervalSince1970)", forKey: kRegisterBeginTime)
        UserDefaults.standard.synchronize()
        if let text = mobileTF.text, !text.isEmpty {
            NetworkManager.shared.post(path: "/ppl/wasnt", parameters: [
                "guqin": text,
                "crosslegged": confusionString
            ]) { (result: ZBHttpResult<BaseModel>?, error: Error?) in
                if let result = result, result.yu == "0" {
                    self.startTimer()
                    ProgressHUD.shared.showToast(result.lan)
                }
            }
        }
    }
    
    @objc func loginBtnClick() {
        if !agreeBtn.isSelected {
            ProgressHUD.shared.showToast("Please agree to the Privacy policy first")
            return
        }
        if isEmptyStr(mobileTF.text) || isEmptyStr(codeTF.text) {
            return
        }
        NetworkManager.shared.post(path: "/ppl/rounded", parameters: [
            "unbelievable": mobileTF.text!,
            "divine": codeTF.text!,
            "bing": confusionString
        ]) { (result: ZBHttpResult<UserInfoModel>?, error: Error?) in
            if let result = result, result.yu == "0" {
                ProgressHUD.shared.showToast(result.lan)
                if let model = result.concerned {
                    UserManager.shared.saveUserInfo(userInfo: model)
                    NetworkManager.shared.updateSessionId(model.victims)
                }
                let app: AppDelegate = UIApplication.shared.delegate as! AppDelegate
                app.window?.rootViewController = MainTabBarController(nibName: nil, bundle: nil)
                app.window?.makeKeyAndVisible()
                
                let loginTime = Int(Date().timeIntervalSince1970 * 1000)
                UserDefaults.standard.setValue(loginTime, forKey: kLastLoginTime)
                UserDefaults.standard.setValue("\(Date().timeIntervalSince1970)", forKey: kRegisterEndTime)
                UserDefaults.standard.synchronize()
            }
        }
    }
    
}
