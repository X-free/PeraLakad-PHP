//
//  PictureDialog.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/19.
//

import UIKit

class PhotoDialog : UIView {
    
    let mainView = UIView()
    let bgView = UIView()
    
    let titleImg = UIImageView()
    let titleLab = UILabel()
    
    let cameraImg = UIImageView()
    let cameraLab = UILabel()
    
    let mediaImg = UIImageView()
    let mediaLab = UILabel()
    
    let closeBtn = UIButton()
    
    var cemaraTap: TapBlock?
    var mediaTap: TapBlock?
    
    static func show(cemaraTap: TapBlock?, mediaTap: TapBlock?) {
        guard let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow }) else { return }
        let dialog = PhotoDialog()
        dialog.cemaraTap = cemaraTap
        dialog.mediaTap = mediaTap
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
        
        cameraImg.image = UIImage(named: "ic_pop_camera")
        bgView.addSubview(cameraImg)
        cameraImg.snp.makeConstraints { make in
            make.left.top.equalTo(50.w)
            make.width.height.equalTo(80.w)
            make.bottom.equalTo(-50.w)
        }
        cameraLab.text = "Photograph"
        cameraLab.font = .systemFont(ofSize: 14.s)
        cameraLab.textAlignment = .center
        bgView.addSubview(cameraLab)
        cameraLab.snp.makeConstraints { make in
            make.top.equalTo(cameraImg.snp.bottom).offset(7.w)
            make.centerX.equalTo(cameraImg)
        }
        
        mediaImg.image = UIImage(named: "ic_pop_pic")
        bgView.addSubview(mediaImg)
        mediaImg.snp.makeConstraints { make in
            make.top.equalTo(50.w)
            make.right.equalTo(-50.w)
            make.width.height.equalTo(80.w)
        }
        mediaLab.text = "Photo album"
        mediaLab.font = .systemFont(ofSize: 14.s)
        mediaLab.textAlignment = .center
        bgView.addSubview(mediaLab)
        mediaLab.snp.makeConstraints { make in
            make.top.equalTo(mediaImg.snp.bottom).offset(7.w)
            make.centerX.equalTo(mediaImg)
        }
        
        let cameraTap = UITapGestureRecognizer.init(target: self, action: #selector(cameraTapClick))
        cameraImg.isUserInteractionEnabled = true
        cameraImg.addGestureRecognizer(cameraTap)
        
        let mediaTap = UITapGestureRecognizer.init(target: self, action: #selector(mediaTapClick))
        mediaImg.isUserInteractionEnabled = true
        mediaImg.addGestureRecognizer(mediaTap)
    }
    
    @objc func closeBtnClick() {
        removeFromSuperview()
    }
    
    @objc func cameraTapClick() {
        cemaraTap?()
        removeFromSuperview()
    }
    
    @objc func mediaTapClick() {
        mediaTap?()
        removeFromSuperview()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
