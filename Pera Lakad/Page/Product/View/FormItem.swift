//
//  FormItem.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/18.
//
import UIKit
import SnapKit

typealias FormOnTap = (_ e:FormItemModel?) -> ()

class FormInputItem: UIView {
    var model: FormItemModel? {
        didSet{
            guard let model = model else {
                return
            }
            titleLab.text = model.injected
            textField.leftView = nil
            textField.rightView = nil
            textField.leftViewMode = .always
            textField.rightViewMode = .always
            textField.placeholder = model.characters
            textField.isEnabled = true
            tapView.isHidden = true
            rightImg.isHidden = true
            textField.padding = UIEdgeInsets(top: 10.w, left: 15.w, bottom: 10.w, right: 15.w)
            tfRightCons?.update(inset: 0)
            if model.mischief == MischiefType.txt.rawValue {
                // 输入框
                textField.keyboardType = model.seduce == 0 ? .default : .decimalPad
                textField.text = model.vary
            } else if model.mischief == MischiefType.select.rawValue {
                textField.isEnabled = false
                if let foundation = model.foundation, let shape = model.shape {
                    let shapeItem = shape.first { $0.foundation == foundation }
                    textField.text = shapeItem?.absolutely
                    if let hateful = shapeItem?.hateful, !hateful.isEmpty {
                        leftImg.kf.setImage(with: URL(string: hateful))
                        textField.leftView = leftView
                        textField.padding = UIEdgeInsets(top: 10.w, left: 50.w, bottom: 10.w, right: 15.w)
                    }
                }
                tfRightCons?.update(inset: 50.w)
                rightImg.isHidden = false
                tapView.isHidden = false
            } else if model.mischief == MischiefType.citySelect.rawValue {
                tfRightCons?.update(inset: 50.w)
                textField.text = model.vary
                tapView.isHidden = false
                textField.isEnabled = false
            }
        }
    }
    
    var onTap: FormOnTap?
    
    let titleLab = UILabel()
    let textBg = UIView()
    let textField = ZBTextField()
    
    var tfRightCons: Constraint?
    
    let leftView = UIView()
    let leftImg = UIImageView()
    
    let rightImg = UIImageView()
    
    let tapView = UIView()
    
    private var textTap: UITapGestureRecognizer?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        titleLab.text = "Title"
        titleLab.font = .systemFont(ofSize: 12.s, weight: .medium)
        addSubview(titleLab)
        titleLab.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.height.equalTo(32.w)
            make.top.equalToSuperview()
        }
        
        addSubview(textBg)
        textBg.backgroundColor = UIColor(hexString: "#EEEEEE")
        textBg.layer.cornerRadius = 12.w
        textBg.layer.masksToBounds = true
        textBg.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.top.equalTo(titleLab.snp.bottom)
            make.height.equalTo(44.w)
            make.bottom.equalTo(-5.w)
        }

        textField.placeholder = "Enter something"
        textField.layer.masksToBounds = true
        textField.padding = UIEdgeInsets(top: 10.w, left: 15.w, bottom: 10.w, right: 15.w)
        textField.delegate = self
        textBg.addSubview(textField)
        textField.snp.makeConstraints { make in
            make.left.top.bottom.equalToSuperview()
            tfRightCons = make.right.equalTo(0).constraint
        }
        
        leftImg.layer.cornerRadius = 12.5.w
        leftImg.layer.masksToBounds = true
        leftView.addSubview(leftImg)
        leftImg.snp.makeConstraints { make in
            make.width.equalTo(25.w)
            make.height.equalTo(25.w)
            make.left.equalTo(15.w)
            make.centerY.equalToSuperview()
        }
        
        rightImg.image = UIImage(named: "ic_go")
        rightImg.isHidden = true
        textBg.addSubview(rightImg)
        rightImg.snp.makeConstraints { make in
            make.width.equalTo(16.w)
            make.height.equalTo(14.w)
            make.right.equalTo(-15.w)
            make.centerY.equalToSuperview()
        }
        
        tapView.isUserInteractionEnabled = true
        addSubview(tapView)
        tapView.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.top.equalTo(titleLab.snp.bottom)
            make.height.equalTo(44.w)
        }
        let tap = UITapGestureRecognizer.init(target: self, action: #selector(textClick))
        tapView.addGestureRecognizer(tap)
    }
    
    @objc func textClick() {
        getTopVC()?.view.endEditing(true)
        if onTap != nil {
            onTap?(model)
            return
        }
        if model?.mischief == MischiefType.select.rawValue, let list = model?.shape {
            SelectDialog.show(title: self.model?.injected ?? "", dataList: list) {
                
            } confirmTap: { option in
                self.textField.text = option.absolutely
                self.model?.foundation = option.foundation
                self.model?.vary = option.absolutely
                
                if let hateful = option.hateful, !hateful.isEmpty {
                    self.leftImg.kf.setImage(with: URL(string: hateful))
                    self.textField.leftView = self.leftView
                    self.textField.padding = UIEdgeInsets(top: 10.w, left: 50.w, bottom: 10.w, right: 15.w)
                }
            }

        } else if model?.mischief == MischiefType.citySelect.rawValue {
             // 地址选择
            if AddressUtils.shared.addressList.isEmpty {
                AddressUtils.shared.getData(showLoad: true) { [weak self] result  in
                    if result {
                        self?.showAddressDialog()
                    }
                }
            } else {
                self.showAddressDialog()
            }
        }
    }
    
    func showAddressDialog() {
//        AddressDialog.show(title: self.model?.injected ?? "", dataList: AddressUtils.shared.addressList, defaultAddress: model?.vary) {
        AddressDialog.show(title: self.model?.injected ?? "", dataList: AddressUtils.shared.addressList, defaultAddress: nil) {
            
        } confirmTap: {[weak self] (address) in
            var currentAddressList = address.components(separatedBy: "-")
            let stradd = currentAddressList.reversed().joined(separator: "-")
            
            self?.model?.vary = stradd
            self?.textField.text = stradd
        }

    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension FormInputItem : UITextFieldDelegate {
    func textFieldDidEndEditing(_ textField: UITextField) {
        model?.vary = textField.text
    }
}
