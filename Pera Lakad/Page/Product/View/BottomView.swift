//
//  BottomView.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/17.
//

import UIKit

typealias TapBlock = () -> ()

class BottomView: UIView {
    let btn = UIButton()
    var onTap: TapBlock?
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .white
        
        setShadow(x: 0, y: -4.w, blurRadius: 15.w, color: .black.withAlphaComponent(0.1))
        btn.setTitle("Continue", for: .normal)
        btn.setTitleColor(.white, for: .normal)
        btn.layer.cornerRadius = 25.w
        btn.layer.masksToBounds = true
        btn.backgroundColor = .primary
        btn.titleLabel?.font = .systemFont(ofSize: 14.s, weight: .bold)
        btn.addTarget(self, action: #selector(btnClick), for: .touchUpInside)
        addSubview(btn)
        btn.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.top.equalTo(10.w)
            make.height.equalTo(50.w)
        }
        
    }
    
    @objc func btnClick() {
        onTap?()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
