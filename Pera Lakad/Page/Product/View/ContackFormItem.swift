//
//  ContackFormItem.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/19.
//

import UIKit
import Contacts

class ContackFormItem : UIView {
    
    var model: ContactPalmModel? {
        didSet{
            sectionBtn.setTitle(model?.attacking, for: .normal)
            relationTF.titleLab.text = model?.joined
            relationTF.textField.placeholder = model?.remaining
            
            mobileTF.titleLab.text = model?.unconsciously
            mobileTF.textField.placeholder = model?.slowed
            var mobile = ""
            if let absolutely = model?.absolutely, !absolutely.isEmpty {
                mobile = absolutely + ": "
            }
            if let gathered = model?.gathered, !gathered.isEmpty {
                mobile = mobile + gathered
            }
            if !mobile.isEmpty {
                mobileTF.textField.text = mobile
            }
            
            if let quickened = model?.quickened {
                for item in quickened {
                    if item.foundation == model?.spiritual {
                        relationTF.textField.text = item.absolutely
                    }
                }
            }
        }
    }
    
    let sectionBtn = GradientButton()
    
    let relationTF = FormInputItem()
    
    let mobileTF = FormInputItem()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .white
        layer.masksToBounds = true
        layer.cornerRadius = 20.w
        
        sectionBtn.gradientColors = [
            .gradientColor1,
            .gradientColor2
        ]
        sectionBtn.setTitle("Emergency Contacts 1", for: .normal)
        sectionBtn.setTitleColor(.white, for: .normal)
        sectionBtn.isUserInteractionEnabled = false
        sectionBtn.layer.masksToBounds = true
        sectionBtn.layer.cornerRadius = 8.w
        sectionBtn.titleLabel?.font = .systemFont(ofSize: 16.s, weight: .bold)
        addSubview(sectionBtn)
        sectionBtn.snp.makeConstraints { make in
            make.height.equalTo(36.w)
            make.left.top.equalTo(15.w)
            make.right.equalTo(-15.w)
        }
        
        relationTF.onTap = {[weak self] e in
            guard let self = self, let list = self.model?.quickened else { return }
            SelectDialog.show(title: "Selection relationship", dataList: list) {
                
            } confirmTap: { option in
                self.relationTF.textField.text = option.absolutely
                self.model?.spiritual = option.foundation
                self.model?.joined = option.absolutely
            }
        }
        relationTF.titleLab.text = "Relationship With Customers"
        relationTF.textField.placeholder = "Please select a relationship"
        relationTF.tapView.isHidden = false
        relationTF.rightImg.isHidden = false
        relationTF.tfRightCons?.update(inset: 50.w)
        addSubview(relationTF)
        relationTF.snp.makeConstraints { make in
            make.top.equalTo(sectionBtn.snp.bottom).offset(5.w)
            make.left.right.equalToSuperview()
        }
        
        mobileTF.onTap = {[weak self] e in
            self?.openContactPicker()
        }
        mobileTF.titleLab.text = "Contact Information"
        mobileTF.textField.placeholder = "Name -Phone Number"
        mobileTF.tapView.isHidden = false
        mobileTF.rightImg.isHidden = false
        mobileTF.tfRightCons?.update(inset: 50.w)
        addSubview(mobileTF)
        mobileTF.snp.makeConstraints { make in
            make.top.equalTo(relationTF.snp.bottom)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(-10.w)
        }
    }
    
    func openContactPicker() {
        Task {
            await ContactPickerManager.shared.pickContact(from: getTopVC()!) { [weak self] contact in
                guard let self = self, let contact = contact else {
                    print("未选择联系人")
                    return
                }
                // 解析联系人信息
                let (name, phone) = ContactPickerManager.shared.parseContact(contact)
                if name.isEmpty {
                    ProgressHUD.shared.showToast("Name cannot be empty")
                    return
                }
                if phone == nil || phone!.isEmpty {
                    ProgressHUD.shared.showToast("The phone number cannot be empty")
                    return
                }
                print("选择的联系人: 姓名=\(name), 电话=\(phone ?? "无")")
                self.model?.absolutely = name
                self.model?.gathered = phone
                self.mobileTF.textField.text = name + ": " + (phone ?? "")
            }
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
