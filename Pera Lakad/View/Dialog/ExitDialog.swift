//
//  SkipDialog 2.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/19.
//


//
//  SkipDialog.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/19.
//

import UIKit

class ExitDialog : UIView {
    
    let bgImg = UIImageView()
    
    let titleLab = UILabel()
    
    let contentLab = UILabel()
    
    let confirmBtn = UIButton()
    
    let closeBtn = UIButton()
    
    var closeTap: TapBlock?
    var confirmTap: TapBlock?
    
    static func show(closeTap: TapBlock?, confirmTap: TapBlock?) {
        guard let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow }) else { return }
        let dialog = ExitDialog()
        dialog.closeTap = closeTap
        dialog.confirmTap = confirmTap
        window.addSubview(dialog)
        dialog.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        backgroundColor = .black.withAlphaComponent(0.5)
        
        bgImg.image = UIImage(named: "bg_pop_exit")
        bgImg.isUserInteractionEnabled = true
        addSubview(bgImg)
        bgImg.snp.makeConstraints { make in
            make.centerX.equalToSuperview().offset(5.w)
            make.centerY.equalToSuperview().offset(-66.w)
            make.width.equalTo(305.w)
            make.height.equalTo(377.w)
        }
        
        titleLab.text = "Really skip verification?"
        titleLab.font = .systemFont(ofSize: 16.s, weight: .bold)
        titleLab.textAlignment = .center
        bgImg.addSubview(titleLab)
        titleLab.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(186.w)
        }
        
        contentLab.textAlignment = .center
        contentLab.font = .systemFont(ofSize: 12.s)
        contentLab.textColor = .lightText
        contentLab.numberOfLines = 0
        let text = "If you leave now, all your efforts will be wasted. Let us help you resolve your financial problems smoothly and get a loan with peace of mind."
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineSpacing = 8.w
        paragraphStyle.alignment = .center
        paragraphStyle.lineBreakMode = .byWordWrapping
        let titleAttributes: [NSAttributedString.Key: Any] = [
            .font: contentLab.font!,
            .foregroundColor: contentLab.textColor!,
            .paragraphStyle: paragraphStyle,
        ]
        contentLab.attributedText = NSAttributedString(string: text, attributes: titleAttributes)
        bgImg.addSubview(contentLab)
        contentLab.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.top.equalTo(titleLab.snp.bottom).offset(13.w)
        }
        
        let attributes: [NSAttributedString.Key: Any] = [
            .font: UIFont.systemFont(ofSize: 12.s),
            .foregroundColor: UIColor.lightText,
            .underlineStyle: NSUnderlineStyle.single.rawValue,
            .underlineColor: UIColor.lightText
        ]
        let attributedTitle = NSAttributedString(string: "Think again", attributes: attributes)
        closeBtn.setAttributedTitle(attributedTitle, for: .normal)
        closeBtn.addTarget(self, action: #selector(closeBtnClick), for: .touchUpInside)
        bgImg.addSubview(closeBtn)
        closeBtn.snp.makeConstraints { make in
            make.width.equalTo(100.w)
            make.height.equalTo(36.w)
            make.centerX.equalToSuperview()
            make.bottom.equalToSuperview()
        }
        
        confirmBtn.titleLabel?.font = .systemFont(ofSize: 14.s, weight: .medium)
        confirmBtn.setTitle("Confirm exit", for: .normal)
        confirmBtn.setTitleColor(.white, for: .normal)
        confirmBtn.layer.cornerRadius = 12.w
        confirmBtn.layer.masksToBounds = true
        confirmBtn.backgroundColor = .primary
        confirmBtn.addTarget(self, action: #selector(confirmBtnClick), for: .touchUpInside)
        bgImg.addSubview(confirmBtn)
        confirmBtn.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.height.equalTo(44.w)
            make.bottom.equalTo(closeBtn.snp.top)
        }
    }
    
    @objc func closeBtnClick() {
        closeTap?()
        removeFromSuperview()
    }
    
    @objc func confirmBtnClick() {
        confirmTap?()
        removeFromSuperview()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
