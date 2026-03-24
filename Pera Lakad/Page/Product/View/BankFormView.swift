//
//  BackFormItem.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/19.
//

import UIKit

class BankFormView : UIView {
    var dataList: [FormItemModel]? {
        didSet{
            guard let dataList = dataList else {
                return
            }
            firstStackView.arrangedSubviews.forEach { view in
                firstStackView.removeArrangedSubview(view)
            }
            secondStackView.arrangedSubviews.forEach { view in
                secondStackView.removeArrangedSubview(view)
            }
            for i in 0..<min(4, dataList.count) {
                let inputItem = FormInputItem()
                inputItem.model = dataList[i]
                firstStackView.addArrangedSubview(inputItem)
            }

            firstStackView.addArrangedSubview(firstTipView)
            firstTipView.snp.makeConstraints { make in
                make.height.equalTo(59.w)
                make.left.right.equalToSuperview()
            }
            
            if (dataList.count > 4) {
                for i in 4..<dataList.count {
                    let inputItem = FormInputItem()
                    inputItem.model = dataList[i]
                    secondStackView.addArrangedSubview(inputItem)
                }
                secondStackView.addArrangedSubview(secondTipView)
                secondTipView.snp.makeConstraints { make in
                    make.height.equalTo(59.w)
                    make.left.right.equalToSuperview()
                }
            }
            
            UIView.performWithoutAnimation {
                secondView.isHidden = dataList.count <= 4
                firstTipView.isHidden = dataList.count < 4
            }
        }
    }
    
    let stackView = UIStackView()
    
    let firstView = UIView()
    
    let firstStackView = UIStackView()
    
    let secondView = UIView()
    let secondStackView = UIStackView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    func setupUI() {
        stackView.axis = .vertical
        stackView.distribution = .fillProportionally
        stackView.alignment = .fill
        stackView.spacing = 15.w
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        firstView.backgroundColor = .white
        firstView.layer.masksToBounds = true
        firstView.layer.cornerRadius = 20.w
        stackView.addArrangedSubview(firstView)
        firstView.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
        }
        
        firstStackView.axis = .vertical
        firstStackView.distribution = .fillProportionally
        firstStackView.alignment = .fill
        firstStackView.spacing = 0
        firstView.addSubview(firstStackView)
        firstStackView.snp.makeConstraints { make in
            make.top.equalTo(49.w)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(-10.w)
        }
        
        secondView.backgroundColor = .white
        secondView.layer.masksToBounds = true
        secondView.layer.cornerRadius = 20.w
        stackView.addArrangedSubview(secondView)
        secondView.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
        }
        
        secondStackView.axis = .vertical
        secondStackView.distribution = .fillProportionally
        secondStackView.alignment = .fill
        secondStackView.spacing = 0
        secondView.addSubview(secondStackView)
        secondStackView.snp.makeConstraints { make in
            make.top.equalTo(5.w)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(-10.w)
        }
    }
    
    lazy var firstTipView: UIView = {
        let view = UIView()
        let img = UIImageView()
        img.image = UIImage(named: "bg_red_line")
        view.addSubview(img)
        img.snp.makeConstraints { make in
            make.top.equalTo(5.w)
            make.centerX.equalToSuperview()
            make.width.equalTo(315.w)
            make.height.equalTo(54.w)
        }
        let lab = UILabel()
        lab.textColor = UIColor(hexString: "F90000")
        lab.font = .systemFont(ofSize: 12.s)
        lab.text = "*After your confirmation,this account will be used as a receipt account to receive the funds"
        lab.numberOfLines = 0
        img.addSubview(lab)
        lab.snp.makeConstraints { make in
            make.left.equalTo(10.w)
            make.right.equalTo(-10.w)
            make.centerY.equalToSuperview()
        }
        return view
    }()
    
    lazy var secondTipView: UIView = {
        let view = UIView()
        let img = UIImageView()
        img.image = UIImage(named: "bg_red_line")
        view.addSubview(img)
        img.snp.makeConstraints { make in
            make.top.equalTo(5.w)
            make.centerX.equalToSuperview()
            make.width.equalTo(315.w)
            make.height.equalTo(54.w)
        }
        let lab = UILabel()
        lab.textColor = UIColor(hexString: "F90000")
        lab.font = .systemFont(ofSize: 12.s)
        lab.text = "Ensure that the account informations correct,otherwise the transfer may fail"
        lab.numberOfLines = 0
        img.addSubview(lab)
        lab.snp.makeConstraints { make in
            make.left.equalTo(10.w)
            make.right.equalTo(-10.w)
            make.centerY.equalToSuperview()
        }
        return view
    }()
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
