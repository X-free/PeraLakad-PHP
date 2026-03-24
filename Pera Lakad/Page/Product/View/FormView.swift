//
//  FormView.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/18.
//
import UIKit

class FormView: UIView {
    
    var dataList:[FormItemModel]!
    
    let stackView = UIStackView()
    
    init(dataList: [FormItemModel]) {
        self.dataList = dataList
        super.init(frame: .zero)
        setupUI()
    }
    
    func setupUI() {
        backgroundColor = .white
        layer.masksToBounds = true
        layer.cornerRadius = 20.w
        stackView.axis = .vertical
        stackView.distribution = .fillProportionally
        stackView.alignment = .fill
        stackView.spacing = 0
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.top.equalTo(15.w)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(-10.w)
        }
        
        for item in dataList {
            let inputItem = FormInputItem()
            inputItem.model = item
            inputItem.onTap = { (e) in
                
            }
            stackView.addArrangedSubview(inputItem)
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
