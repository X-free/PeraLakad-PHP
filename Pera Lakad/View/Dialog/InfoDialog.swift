//
//  InfoDialog.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/20.
//

import UIKit

class InfoDialog : UIView {
    
    let mainView = UIView()
    let bgView = UIView()
    
    let titleImg = UIImageView()
    let titleLab = UILabel()
    
    let nameLab = UILabel()
    let nameTF = ZBTextField()
    
    let idLab = UILabel()
    let idFT = ZBTextField()
    
    let birthLab = UILabel()
    let birthTF = ZBTextField()
    
    let confirmBtn = UIButton()
    let closeBtn = UIButton()
    
    var closeTap: TapBlock?
    var confirmTap: TapBlock?
    
    var firmament: String = ""
    var model: PersonalInfoModel? {
        didSet {
            nameTF.text = model?.absolutely
            idFT.text = model?.sect
            birthTF.text = model?.belongs
        }
    }
    
    static func show(type: String, model: PersonalInfoModel?, closeTap: TapBlock?, confirmTap: TapBlock?) {
        guard let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow }) else { return }
        let dialog = InfoDialog()
        dialog.closeTap = closeTap
        dialog.confirmTap = confirmTap
        dialog.model = model
        dialog.firmament = type
        window.addSubview(dialog)
        dialog.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        backgroundColor = .black.withAlphaComponent(0.5)
        
        addSubview(mainView)
        mainView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.right.equalToSuperview()
        }
        
        bgView.backgroundColor = .white
        bgView.layer.masksToBounds = true
        bgView.layer.cornerRadius = 20.w
        mainView.addSubview(bgView)
        bgView.snp.makeConstraints { make in
            make.top.equalTo(20.w)
            make.left.equalTo(25.w)
            make.right.equalTo(-25.w)
        }
        
        titleImg.image = UIImage(named: "bg_pop_title")
        titleImg.isUserInteractionEnabled = true
        mainView.addSubview(titleImg)
        titleImg.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(bgView.snp.top).offset(-20.w)
            make.width.equalTo(180.w)
            make.height.equalTo(50.w)
        }
        
        titleLab.text = "Upload method"
        titleLab.font = .systemFont(ofSize: 16.s, weight: .bold)
        titleLab.textAlignment = .center
        titleLab.textColor = .white
        titleImg.addSubview(titleLab)
        titleLab.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(6.w)
            make.height.equalTo(44.w)
        }
        
        closeBtn.setBackgroundImage(UIImage(named: "ic_close"), for: .normal)
        closeBtn.addTarget(self, action: #selector(closeBtnClick), for: .touchUpInside)
        mainView.addSubview(closeBtn)
        closeBtn.snp.makeConstraints { make in
            make.width.equalTo(34.w)
            make.height.equalTo(34.w)
            make.centerX.equalToSuperview()
            make.bottom.equalToSuperview()
            make.top.equalTo(bgView.snp.bottom).offset(15.w)
        }
        
        nameLab.text = "ID card name"
        nameLab.font = .systemFont(ofSize: 14.s, weight: .medium)
        nameLab.textColor = .secondaryText
        bgView.addSubview(nameLab)
        nameLab.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.top.equalTo(48.w)
            make.height.equalTo(26.w)
        }
        
        nameTF.placeholder = "Enter ID card name"
        nameTF.backgroundColor = UIColor(hexString: "#DEEBFF")
        nameTF.layer.cornerRadius = 12.w
        nameTF.layer.masksToBounds = true
        nameTF.delegate = self
        bgView.addSubview(nameTF)
        nameTF.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.top.equalTo(nameLab.snp.bottom)
            make.height.equalTo(42.w)
        }
        
        idLab.text = "ID card number"
        idLab.font = .systemFont(ofSize: 14.s, weight: .medium)
        idLab.textColor = .secondaryText
        bgView.addSubview(idLab)
        idLab.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.height.equalTo(26.w)
            make.top.equalTo(nameTF.snp.bottom).offset(14.w)
        }
        
        idFT.placeholder = "Enter ID card number"
        idFT.backgroundColor = UIColor(hexString: "#DEEBFF")
        idFT.layer.cornerRadius = 12.w
        idFT.layer.masksToBounds = true
        idFT.delegate = self
        bgView.addSubview(idFT)
        idFT.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.top.equalTo(idLab.snp.bottom)
            make.height.equalTo(42.w)
        }
        
        birthLab.text = "Birthday"
        birthLab.font = .systemFont(ofSize: 14.s, weight: .medium)
        birthLab.textColor = .secondaryText
        bgView.addSubview(birthLab)
        birthLab.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.height.equalTo(26.w)
            make.top.equalTo(idFT.snp.bottom).offset(14.w)
        }
        
        birthTF.placeholder = "Choose a birthday"
        birthTF.backgroundColor = UIColor(hexString: "#DEEBFF")
        birthTF.layer.cornerRadius = 12.w
        birthTF.layer.masksToBounds = true
        birthTF.delegate = self
        bgView.addSubview(birthTF)
        birthTF.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.top.equalTo(birthLab.snp.bottom)
            make.height.equalTo(42.w)
        }
        
        let rightView = UIView()
        let rightImg = UIImageView()
        rightImg.image = UIImage(named: "ic_go")
        rightView.addSubview(rightImg)
        rightImg.snp.makeConstraints { make in
            make.width.equalTo(16.w)
            make.height.equalTo(14.w)
            make.right.equalTo(-15.w)
            make.left.equalTo(15.w)
            make.centerY.equalToSuperview()
        }
        birthTF.rightView = rightView
        birthTF.rightViewMode = .always
        
        let tapView = UIView()
        birthTF.addSubview(tapView)
        tapView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        tapView.isUserInteractionEnabled = true
        let tap = UITapGestureRecognizer.init(target: self, action: #selector(birthTFClick))
        tapView.addGestureRecognizer(tap)
        
        confirmBtn.titleLabel?.font = .systemFont(ofSize: 16.s, weight: .medium)
        confirmBtn.setTitle("Confirm", for: .normal)
        confirmBtn.setTitleColor(.white, for: .normal)
        confirmBtn.layer.cornerRadius = 29.w
        confirmBtn.layer.masksToBounds = true
        confirmBtn.backgroundColor = .black
        confirmBtn.addTarget(self, action: #selector(confirmBtnClick), for: .touchUpInside)
        bgView.addSubview(confirmBtn)
        confirmBtn.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.height.equalTo(58.w)
            make.bottom.equalTo(-15.w)
            make.top.equalTo(birthTF.snp.bottom).offset(25.w)
        }
        
        setupTapGesture()
    }
    
    private func setupTapGesture() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tapGesture.cancelsTouchesInView = false
        addGestureRecognizer(tapGesture)
    }
    
    // 收起键盘
    @objc private func dismissKeyboard() {
        endEditing(true)
    }
    
    @objc func birthTFClick() {
        endEditing(true)
        self.alpha = 0
//        DateDialog.show(day: self.model?.qi ?? "1", month: self.model?.enlightenment ?? "1", year: self.model?.chu ?? "1990") { [weak self] in
//            self?.alpha = 1
//        } confirmTap: { [weak self] (day, month, year) in
//            self?.alpha = 1
//            self?.birthTF.text = "\(day)-\(month)-\(year)"
//            self?.model?.qi = day
//            self?.model?.enlightenment = month
//            self?.model?.chu = year
//        }
        
        DateDialog.show(day: self.model?.belongs ?? "", month: "", year: "") { [weak self] in
            self?.alpha = 1
        } confirmTap: { [weak self] (day, month, year) in
            self?.alpha = 1
            self?.birthTF.text = day
            self?.model?.belongs = day
            
//            self?.model?.qi = day
//            self?.model?.enlightenment = month
//            self?.model?.chu = year
        }
    }
    
    @objc func closeBtnClick() {
        endEditing(true)
        closeTap?()
        removeFromSuperview()
    }
    
    @objc func confirmBtnClick() {
        endEditing(true)
        if isEmptyStr(nameTF.text) {
            ProgressHUD.shared.showToast("Enter ID card name", duration: 2)
            return
        }
        if isEmptyStr(idFT.text) {
            ProgressHUD.shared.showToast("Enter ID card number", duration: 2)
            return
        }
        if isEmptyStr(birthTF.text) {
            ProgressHUD.shared.showToast("Choose a birthday", duration: 2)
            return
        }
        NetworkManager.shared.post(path: "/ppl/enrolled", parameters: [
            "belongs": self.birthTF.text ?? "",
            "sect": self.idFT.text ?? "",
            "absolutely": self.nameTF.text ?? "",
            "foundation": "11",
            "firmament": self.firmament,
            "honorable": confusionString
        ]) { [weak self] (result: ZBHttpResult<BaseModel>?, error: Error?) in
            if let result = result, result.yu == "0" {
                self?.confirmTap?()
                self?.removeFromSuperview()
            }
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension InfoDialog : UITextFieldDelegate {
    
}
