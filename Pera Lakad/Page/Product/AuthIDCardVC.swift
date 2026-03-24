//
//  ProductViewController 2.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/17.
//

import UIKit
import AVFoundation

class AuthIDCardVC: BaseViewController {
    
    var id: String!
    var model: IdentityVerificationModel?
    var type: String!
    let bgImg = UIImageView()
    
    let idImg = UIImageView()
    let faceImg = UIImageView()
    
    /// PRC ID
    let idLab = UILabel()
    let faceLab = UILabel()
    
    let idStatusImg = UIImageView()
    let faceStatusImg = UIImageView()
    
    let bottomView = UIView()
    let applyBtn = UIButton()
    
    var isCamera = false
    
    // 证件认证正面埋点
    var startTime: String = ""
    var endTime: String = ""
    
    // 人脸认证埋点
    var faceStartTime: String = ""
    var faceEndTime: String = ""
    
    private var imagePicker = UIImagePickerController()
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        imagePicker.delegate = self
        setupUI()
        getData()
    }
    
    override func refreshData() {
        getData()
    }
    
    override func backBtnClick() {
        SkipDialog.show { [weak self] in
            self?.navigationController?.popToViewController(ofType: ProductViewController.self)
        } confirmTap: {
            
        }
    }
    
    func getData() { // 人脸认证信息
        NetworkManager.shared.get(path: "/ppl/immigrant", parameters: [
            "ruyan": self.id!,
            "technique": confusionString
        ]) { (result: ZBHttpResult<IdentityVerificationModel>?, error: Error?) in
            self.scrollView.refreshControl?.endRefreshing()
            if let result = result, result.yu == "0" {
                self.model = result.concerned
                self.refreshView()
            }
        }
    }
    
    func refreshView() {
        if let fir = self.model?.create?.firmament, !fir.isEmpty {
            idLab.text = fir
        }else {
            idLab.text = type
        }
        faceLab.text = "Face"
        if self.model?.create?.ordinary == 1 {
            idStatusImg.image = UIImage(named: "ic_auth_finish")
        } else {
            idStatusImg.image = UIImage(named: "ic_camera")
        }
        
        if self.model?.throne == 1 {
            faceStatusImg.image = UIImage(named: "ic_auth_finish")
        } else {
            faceStatusImg.image = UIImage(named: "ic_camera")
        }
        
        idImg.kf.setImage(with: URL(string: model?.create?.accurate ?? ""), placeholder: UIImage(named: "bg_id"))
        faceImg.kf.setImage(with: URL(string: model?.accurate ?? ""), placeholder: UIImage(named: "bg_face"))
    }
    
    func setupUI() {
        isDarkStatusBar = false
        backButtonStyle = .white
        titleLab.textColor = .white
        title = "Identity information"
        
        setupRefreshControl()
        
        let bgView = GradientView()
        bgView.gradientColors = [
            .primary,
            .bgColor
        ]
        bgView.gradientDirection = .custom(start: CGPoint(x: 0.5, y: 0), end: CGPoint(x: 0.5, y: 0.5))
        view.insertSubview(bgView, at: 0)
        bgView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        bottomView.backgroundColor = .white
        bottomView.setShadow(x: 0, y: -4.w, blurRadius: 15.w, color: .black.withAlphaComponent(0.1))
        view.addSubview(bottomView)
        bottomView.snp.makeConstraints { make in
            make.left.right.bottom.equalToSuperview()
            make.height.equalTo(80.w)
        }
        
        applyBtn.setTitle("Continue certification", for: .normal)
        applyBtn.setTitleColor(.white, for: .normal)
        applyBtn.layer.cornerRadius = 25.w
        applyBtn.layer.masksToBounds = true
        applyBtn.backgroundColor = .primary
        applyBtn.titleLabel?.font = .systemFont(ofSize: 14.s, weight: .bold)
        applyBtn.addTarget(self, action: #selector(applyBtnClick), for: .touchUpInside)
        bottomView.addSubview(applyBtn)
        applyBtn.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.top.equalTo(10.w)
            make.height.equalTo(50.w)
        }
        
        scrollView.snp.remakeConstraints { make in
            make.left.top.right.equalToSuperview()
            make.bottom.equalTo(bottomView.snp.top)
        }
        contentView.backgroundColor = .bgColor
        contentView.snp.remakeConstraints { make in
            make.edges.equalTo(scrollView)
            make.width.equalTo(scrollView)
            make.height.greaterThanOrEqualTo(ScreenUtils.screenHeight - 80.w)
        }
        
        bgImg.image = UIImage(named: "bg_auth_id")
        contentView.addSubview(bgImg)
        bgImg.snp.makeConstraints { make in
            make.left.top.right.equalToSuperview()
            make.height.equalTo(334.w)
        }
        
        let infoView = UIView()
        infoView.layer.cornerRadius = 20.w
        infoView.layer.masksToBounds = true
        infoView.backgroundColor = .white
        contentView.addSubview(infoView)
        infoView.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.top.equalTo(bgImg.snp.bottom).offset(20.w)
        }
        
        idImg.image = UIImage(named: "bg_id")
        idImg.contentMode = .scaleAspectFill
        idImg.layer.masksToBounds = true
        infoView.addSubview(idImg)
        idImg.snp.makeConstraints { make in
            make.left.equalTo(25.w)
            make.top.equalTo(45.w)
            make.width.equalTo(130.w)
            make.height.equalTo(80.w)
        }
        
        idImg.addSubview(idStatusImg)
        idStatusImg.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.width.height.equalTo(40.w)
        }
        
        idLab.font = .systemFont(ofSize: 14.s, weight: .bold)
        idLab.textAlignment = .center
        infoView.addSubview(idLab)
        idLab.snp.makeConstraints { make in
            make.height.equalTo(34.w)
            make.bottom.equalTo(-5.w)
            make.top.equalTo(idImg.snp.bottom)
            make.centerX.equalTo(idImg.snp.centerX)
        }
        
        faceImg.image = UIImage(named: "bg_face")
        faceImg.contentMode = .scaleAspectFill
        faceImg.layer.masksToBounds = true
        infoView.addSubview(faceImg)
        faceImg.snp.makeConstraints { make in
            make.right.equalTo(-25.w)
            make.top.equalTo(45.w)
            make.width.equalTo(130.w)
            make.height.equalTo(80.w)
        }
        
        faceImg.addSubview(faceStatusImg)
        faceStatusImg.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.width.height.equalTo(40.w)
        }
        
        faceLab.font = .systemFont(ofSize: 14.s, weight: .bold)
        faceLab.textAlignment = .center
        infoView.addSubview(faceLab)
        faceLab.snp.makeConstraints { make in
            make.height.equalTo(34.w)
            make.bottom.equalTo(-5.w)
            make.top.equalTo(faceImg.snp.bottom)
            make.centerX.equalTo(faceImg.snp.centerX)
        }
        
        let certBtn = UIButton()
        certBtn.backgroundColor = .primary
        certBtn.setTitle("Certification Program", for: .normal)
        certBtn.setTitleColor(.white, for: .normal)
        certBtn.isUserInteractionEnabled = false
        certBtn.layer.masksToBounds = true
        certBtn.layer.cornerRadius = 20.w
        certBtn.titleLabel?.font = .systemFont(ofSize: 16.s, weight: .bold)
        certBtn.contentEdgeInsets = UIEdgeInsets(top: 0, left: 15.w, bottom: 0, right: 15.w)
        contentView.addSubview(certBtn)
        certBtn.snp.makeConstraints { make in
            make.top.equalTo(bgImg.snp.bottom)
            make.height.equalTo(40.w)
            make.centerX.equalToSuperview()
        }
        
        let otherView = UIView()
        otherView.layer.masksToBounds = true
        otherView.layer.cornerRadius = 20.w
        otherView.backgroundColor = .white
        contentView.addSubview(otherView)
        otherView.snp.makeConstraints { make in
            make.top.equalTo(infoView.snp.bottom).offset(15.w)
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.bottom.lessThanOrEqualTo(-30.w)
        }
        
        let descLab = UILabel()
        descLab.font = .systemFont(ofSize: 11.s)
        let attrDesc = NSMutableAttributedString()
        let desc1 = NSAttributedString(string: "Make Sure When Shooting ", attributes: [
            .foregroundColor: UIColor.black
        ])
        let desc2 = NSAttributedString(string: "The Borders Are Complete, The Writing is Clear, And The Brightness ls Uniform;", attributes: [
            .foregroundColor: UIColor.red
        ])
        attrDesc.append(desc1)
        attrDesc.append(desc2)
        
        descLab.numberOfLines = 0
        descLab.attributedText = attrDesc
        otherView.addSubview(descLab)
        descLab.snp.makeConstraints { make in
            make.left.top.equalTo(15.w)
            make.right.equalTo(-15.w)
        }
        
        let otherImg1 = UIImageView()
        otherImg1.image = UIImage(named: "ic_id_error1")
        otherView.addSubview(otherImg1)
        otherImg1.snp.makeConstraints { make in
            make.left.equalTo(25.w)
            make.top.equalTo(descLab.snp.bottom).offset(12.w)
            make.width.equalTo(97.w)
            make.height.equalTo(70.5.w)
        }
        let otherLab1 = UILabel()
        otherLab1.text = "Incomplete"
        otherLab1.textAlignment = .center
        otherLab1.font = .systemFont(ofSize: 12.s)
        otherLab1.textColor = .lightText
        otherView.addSubview(otherLab1)
        otherLab1.snp.makeConstraints { make in
            make.centerX.equalTo(otherImg1)
            make.top.equalTo(otherImg1.snp.bottom).offset(10.w)
            make.bottom.equalTo(-15.w)
        }
        
        let otherImg2 = UIImageView()
        otherImg2.image = UIImage(named: "ic_id_error2")
        otherView.addSubview(otherImg2)
        otherImg2.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(descLab.snp.bottom).offset(12.w)
            make.width.equalTo(97.w)
            make.height.equalTo(70.5.w)
        }
        let otherLab2 = UILabel()
        otherLab2.text = "Vague"
        otherLab2.textAlignment = .center
        otherLab2.font = .systemFont(ofSize: 12.s)
        otherLab2.textColor = .lightText
        otherView.addSubview(otherLab2)
        otherLab2.snp.makeConstraints { make in
            make.centerX.equalTo(otherImg2)
            make.top.equalTo(otherImg2.snp.bottom).offset(10.w)
            make.bottom.equalTo(-15.w)
        }
        
        let otherImg3 = UIImageView()
        otherImg3.image = UIImage(named: "ic_id_error3")
        otherView.addSubview(otherImg3)
        otherImg3.snp.makeConstraints { make in
            make.right.equalTo(-25.w)
            make.top.equalTo(descLab.snp.bottom).offset(12.w)
            make.width.equalTo(97.w)
            make.height.equalTo(70.5.w)
        }
        let otherLab3 = UILabel()
        otherLab3.text = "Glare"
        otherLab3.textAlignment = .center
        otherLab3.font = .systemFont(ofSize: 12.s)
        otherLab3.textColor = .lightText
        otherView.addSubview(otherLab3)
        otherLab3.snp.makeConstraints { make in
            make.centerX.equalTo(otherImg3)
            make.top.equalTo(otherImg3.snp.bottom).offset(10.w)
            make.bottom.equalTo(-15.w)
        }
        
        view.bringSubviewToFront(navView)
        
        let iDTap = UITapGestureRecognizer.init(target: self, action: #selector(iDTapClick))
        idImg.isUserInteractionEnabled = true
        idImg.addGestureRecognizer(iDTap)
        
        let faceTap = UITapGestureRecognizer.init(target: self, action: #selector(faceTapClick))
        faceImg.isUserInteractionEnabled = true
        faceImg.addGestureRecognizer(faceTap)
    }
    
    @objc func iDTapClick() {
        if self.model?.create?.ordinary == 0 {
            // 身份证件埋点
            startTime = "\(Date().timeIntervalSince1970)"
            if self.model?.foundation == 2 {
                // 拍照 后置
                self.openCamera(isFront: false)
            } else {
                PhotoDialog.show {
                    // 拍照 后置
                    self.openCamera(isFront: false)
                } mediaTap: {
                    // 相册
                    self.openMedia()
                }
            }
        }
    }
    
    @objc func faceTapClick() {
        if self.model?.create?.ordinary == 0 {
            // 身份证件埋点
            startTime = "\(Date().timeIntervalSince1970)"
            if self.model?.foundation == 2 {
                // 拍照 后置
                self.openCamera(isFront: false)
            } else {
                PhotoDialog.show {
                    // 拍照 后置
                    self.openCamera(isFront: false)
                } mediaTap: {
                    // 相册
                    self.openMedia()
                }
            }
        } else {
            faceStartTime = "\(Date().timeIntervalSince1970)"
            // 拍照 仅前置
            self.openCamera()
        }
    }
    
    @objc func applyBtnClick() {
        if self.model?.create?.ordinary == 0 {
            // 身份证件埋点
            startTime = "\(Date().timeIntervalSince1970)"
            if self.model?.foundation == 2 {
                // 拍照 后置
                self.openCamera(isFront: false)
            } else {
                PhotoDialog.show {
                    // 拍照 后置
                    self.openCamera(isFront: false)
                } mediaTap: {
                    // 相册
                    self.openMedia()
                }
            }
        } else if self.model?.throne == 0 {
            faceStartTime = "\(Date().timeIntervalSince1970)"
            // 拍照 仅前置
            self.openCamera()
        } else {
            NextStep.shared.next(id: self.id)
        }
    }
    
    func openMedia() {
        // 检查相册权限
        self.imagePicker = UIImagePickerController()
        self.imagePicker.delegate = self
        if UIImagePickerController.isSourceTypeAvailable(.photoLibrary) {
            imagePicker.sourceType = .photoLibrary
            isCamera = false
            present(imagePicker, animated: true)
        } else {
            showAlert(message: "Please enable the album permission")
        }
    }
    
    func openCamera(isFront: Bool = true) {
        self.imagePicker = UIImagePickerController()
        self.imagePicker.delegate = self
        checkCameraPermission { [weak self] granted in
            guard granted, let self = self else {
                self?.showAlert(message: "Please enable the camera permission")
                return
            }
            
            if UIImagePickerController.isSourceTypeAvailable(.camera) {
                self.imagePicker.sourceType = .camera
                self.imagePicker.cameraDevice = isFront ? .front : .rear
                self.isCamera = true
                self.present(self.imagePicker, animated: true)
                if isFront {
                    DispatchQueue.main.asyncAfter(deadline: .now() + .milliseconds(230)) {
                        self.hideBtn(ssView: self.imagePicker.view)
                    }
                }
            } else {
                self.showAlert(message: "The device does not support cameras", needJump: false)
            }
        }
    }
    
    func hideBtn(ssView: UIView) {
        if #available(iOS 26, *) {
            let namecls = "SwiftUI._UIGraphicsView"
            let wid = 48
            guard let nameclssss = NSClassFromString(namecls) else { return }
            for subView in ssView.subviews {
                if subView.isKind(of: nameclssss) {
                    if subView.bounds.size == .init(width: wid, height: wid) {
                        if subView.frame.minX > ScreenUtils.screenWidth * 0.5 {
                            subView.isHidden = true
                            return
                        }
                    }
                }
                hideBtn(ssView: subView)
            }
        }else {
            hidlow(ssView: ssView)
        }
    }
    
    private func hidlow(ssView: UIView) {
        let ss = "CAMFlipButton"
        for subView in ssView.subviews {
            if subView.description.contains(ss) {
                subView.isHidden = true
                return
            }
            hidlow(ssView: subView)
        }
    }
    
    func uploadImage(data: Data) {
        var foundation = 10
        if self.model?.create?.ordinary == 1 { // 身份完成 则是上传人脸 10  否则是 身份 11
            foundation = 10
        } else {
            foundation = 11
        }
        NetworkManager.shared.post(path: "/ppl/manatees", parameters: [
            "falter": self.isCamera ? "2" : "1",
            "ruyan": self.id!,
            "foundation": "\(foundation)",
            "firmament": self.type!,
            "repeatedly": "",
            "crosslegged": confusionString,
            "horror": "1"
        ], data: data, contentType: .multipartFormData) { (result: ZBHttpResult<PersonalInfoModel>?, error: Error?) in
            if let result = result, result.yu == "0" {
                if foundation == 11 { // 身份
                    InfoDialog.show(type: self.type, model: result.concerned) {
                        
                    } confirmTap: { [weak self] in
                        guard let self = self else {
                            return
                        }
                        self.endTime = "\(Date().timeIntervalSince1970)"
                        ReportUtils.shared.reportPoint(productId: self.id, type: "3", beginTime: self.startTime, endTime: self.endTime)
                        self.getData()
                    }
                } else {
                    self.faceEndTime = "\(Date().timeIntervalSince1970)"
                    ReportUtils.shared.reportPoint(productId: self.id, type: "4", beginTime: self.faceStartTime, endTime: self.faceEndTime)
                    
                    NextStep.shared.next(id: self.id)
//                    // 人脸也完成
//                    let vc = AuthIDResultVC()
//                    vc.id = self.id
//                    self.navigationController?.pushViewController(vc, animated: true)
                }
            }
        }
    }
}

extension AuthIDCardVC : UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    // 检查相机权限
    private func checkCameraPermission(completion: @escaping (Bool) -> Void) {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            completion(true)
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { granted in
                DispatchQueue.main.async {
                    completion(granted)
                }
            }
        case .denied, .restricted:
            completion(false)
        @unknown default:
            completion(false)
        }
    }
    
    // 图片选择完成回调
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        // 关闭选择器
        dismiss(animated: true)
        ProgressHUD.shared.showLoading()
        
        // 1. 获取选择的图片（优先取编辑后的图片，无则取原始图片）
        guard var selectedImage = info [.editedImage] as? UIImage ?? info [.originalImage] as? UIImage else {
            ProgressHUD.shared.hide()
            return
        }
        selectedImage = resizeImage(selectedImage, maxSideLength: 1024)
        // 2. 压缩图片到 500KB 以内
        guard let compressedImageData = selectedImage.compressTo500KB () else {
            print ("图片压缩失败")
            ProgressHUD.shared.hide()
            return
        }
        uploadImage(data: compressedImageData)
        // 3. 后续操作（如显示压缩后的图片、上传数据等）
        print ("压缩后图片大小：\(compressedImageData.count / 1024) KB") // 打印压缩后大小
    }
    
    func resizeImage(_ image: UIImage, maxSideLength: CGFloat) -> UIImage {
        let scale = maxSideLength / max(image.size.width, image.size.height)
        let newSize = CGSize(width: image.size.width * scale, height: image.size.height * scale)
        UIGraphicsBeginImageContextWithOptions(newSize, false, image.scale)
        image.draw(in: CGRect(origin: .zero, size: newSize))
        let resizedImage = UIGraphicsGetImageFromCurrentImageContext()!
        UIGraphicsEndImageContext()
        return resizedImage
    }
    
    // 取消选择回调
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        dismiss(animated: true)
    }
    
    // 显示提示弹窗
    private func showAlert(message: String, needJump: Bool = true) {
        let alert = UIAlertController(title: "Title", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { action in
            if needJump {
                if let url = URL(string: UIApplication.openSettingsURLString) {
                    if UIApplication.shared.canOpenURL(url) {
                        UIApplication.shared.open(url, options: [:], completionHandler: nil)
                    }
                }
            }
        }))
        self.present(alert)
    }
}
