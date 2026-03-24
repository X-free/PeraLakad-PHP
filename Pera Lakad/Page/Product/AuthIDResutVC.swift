//
//  AuthIDCardVC 2.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/17.
//


import UIKit

class AuthIDResultVC: BaseViewController {

    var id: String!
    let bgImg = UIImageView()
    
    let nameLab = UILabel()
    let idLab = UILabel()
    let dateLab = UILabel()
    
    var model: IdentityVerificationModel?
    
    override func backBtnClick() {
        self.navigationController?.popToViewController(ofType: ProductViewController.self)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        getData()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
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
    
    override func refreshData() {
        getData()
    }
    
    func refreshView() {
        nameLab.text = model?.create?.prodigies?.absolutely
        idLab.text = model?.create?.prodigies?.sect
        dateLab.text = model?.create?.prodigies?.belongs
    }
    
    func setupUI() {
        title = "Verify the results"
        setupRefreshControl()
        contentView.backgroundColor = .bgColor

        bgImg.image = UIImage(named: "bg_id_result")
        contentView.addSubview(bgImg)
        bgImg.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.width.equalTo(335.w)
            make.height.equalTo(442.w)
            make.top.equalTo(44.w)
        }
        
        let resultLab = UILabel()
        resultLab.text = "Verify the results"
        resultLab.font = .systemFont(ofSize: 14.s, weight: .bold)
        bgImg.addSubview(resultLab)
        resultLab.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.top.equalTo(10.w)
            make.height.equalTo(44.w)
        }
        
        let statusBtn = UIButton()
        statusBtn.isUserInteractionEnabled = false
        statusBtn.setBackgroundImage(UIImage(named: "bg_id_status"), for: .normal)
        statusBtn.setTitle("Efficient", for: .normal)
        statusBtn.setTitleColor(.white, for: .normal)
        statusBtn.titleLabel?.font = .systemFont(ofSize: 12.s, weight: .bold)
        bgImg.addSubview(statusBtn)
        statusBtn.snp.makeConstraints { make in
            make.left.equalTo(resultLab.snp.right).offset(4.w)
            make.centerY.equalTo(resultLab)
            make.width.equalTo(63.w)
            make.height.equalTo(18.w)
        }
        
        let congratLab = UILabel()
        congratLab.text = "Congratulations"
        congratLab.textColor = .white
        congratLab.font = .systemFont(ofSize: 14.s, weight: .bold)
        bgImg.addSubview(congratLab)
        congratLab.snp.makeConstraints { make in
            make.left.equalTo(30.w)
            make.top.equalTo(84.w)
        }
        
        let identityLab = UILabel()
        identityLab.text = "IDENTITY \nAUTHENTICATION"
        identityLab.textColor = .white
        identityLab.font = .systemFont(ofSize: 20.s, weight: .heavy)
        identityLab.numberOfLines = 0
        bgImg.addSubview(identityLab)
        identityLab.snp.makeConstraints { make in
            make.left.equalTo(30.w)
            make.top.equalTo(congratLab.snp.bottom).offset(5.w)
        }
        
        let midLab = UILabel()
        midLab.text = "Smart Assessment | Safe and Reliable"
        midLab.font = .systemFont(ofSize: 14.s, weight: .medium)
        midLab.textAlignment = .center
        bgImg.addSubview(midLab)
        midLab.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(243.w)
        }
        
        let labKey1 = UILabel()
        labKey1.text = "Upload"
        labKey1.textAlignment = .center
        labKey1.font = .systemFont(ofSize: 12.s, weight: .bold)
        bgImg.addSubview(labKey1)
        labKey1.snp.makeConstraints { make in
            make.top.equalTo(330.w)
            make.left.equalTo(23.w)
            make.width.equalTo(77.w)
        }
        
        let labKey2 = UILabel()
        labKey2.text = "Authenti"
        labKey2.textAlignment = .center
        labKey2.font = .systemFont(ofSize: 12.s, weight: .bold)
        bgImg.addSubview(labKey2)
        labKey2.snp.makeConstraints { make in
            make.centerY.equalTo(labKey1)
            make.centerX.equalToSuperview()
        }
        
        let labKey3 = UILabel()
        labKey3.text = "Get"
        labKey3.textAlignment = .center
        labKey3.font = .systemFont(ofSize: 12.s, weight: .bold)
        bgImg.addSubview(labKey3)
        labKey3.snp.makeConstraints { make in
            make.centerY.equalTo(labKey1)
            make.right.equalTo(-43.w)
            make.width.equalTo(40.w)
        }
        
        let labValue1 = UILabel()
        labValue1.text = "information"
        labValue1.textAlignment = .center
        labValue1.font = .systemFont(ofSize: 12.s)
        labValue1.textColor = .lightText
        bgImg.addSubview(labValue1)
        labValue1.snp.makeConstraints { make in
            make.top.equalTo(labKey1.snp.bottom).offset(2.w)
            make.left.equalTo(23.w)
            make.width.equalTo(77.w)
        }
        
        let labValue2 = UILabel()
        labValue2.text = "cation"
        labValue2.textAlignment = .center
        labValue2.font = .systemFont(ofSize: 12.s)
        labValue2.textColor = .lightText
        bgImg.addSubview(labValue2)
        labValue2.snp.makeConstraints { make in
            make.centerY.equalTo(labValue1)
            make.centerX.equalToSuperview()
        }
        
        let labValue3 = UILabel()
        labValue3.text = "Quota"
        labValue3.textAlignment = .center
        labValue3.font = .systemFont(ofSize: 12.s)
        labValue3.textColor = .lightText
        bgImg.addSubview(labValue3)
        labValue3.snp.makeConstraints { make in
            make.centerY.equalTo(labValue1)
            make.right.equalTo(-43.w)
            make.width.equalTo(40.w)
        }
        
        let continueBtn = UIButton()
        continueBtn.setBackgroundImage(UIImage(named: "bg_id_result_btn"), for: .normal)
        continueBtn.setTitle("Continue", for: .normal)
        continueBtn.setTitleColor(.white, for: .normal)
        continueBtn.titleLabel?.font = .systemFont(ofSize: 16.w, weight: .bold)
        continueBtn.addTarget(self, action: #selector(continueBtnClick), for: .touchUpInside)
        continueBtn.contentEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: 8.w, right: 0)
        bgImg.isUserInteractionEnabled = true
        bgImg.addSubview(continueBtn)
        continueBtn.snp.makeConstraints { make in
            make.width.equalTo(313.w)
            make.height.equalTo(58.w)
            make.bottom.equalTo(-7.w)
            make.centerX.equalToSuperview()
        }
        
        buildInfoView()
                
        view.bringSubviewToFront(navView)
    }
    
    func buildInfoView() {
        let infoView = UIView()
        infoView.layer.cornerRadius = 20.w
        infoView.layer.masksToBounds = true
        infoView.layer.borderColor = UIColor.white.cgColor
        infoView.layer.borderWidth = 2
        infoView.backgroundColor = .white.withAlphaComponent(0.5)
        contentView.addSubview(infoView)
        infoView.snp.makeConstraints { make in
            make.left.equalTo(20.w)
            make.right.equalTo(-20.w)
            make.top.equalTo(bgImg.snp.bottom).offset(15.w)
            make.bottom.lessThanOrEqualTo(-20.w)
        }
        
        let certLab = UILabel()
        certLab.text = "Certification Information"
        certLab.font = .systemFont(ofSize: 14.s, weight: .bold)
        infoView.addSubview(certLab)
        certLab.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.top.equalTo(15.w)
            make.height.equalTo(29.w)
        }
        
        let infoBgView = UIView()
        infoBgView.backgroundColor = .white
        infoView.addSubview(infoBgView)
        infoBgView.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.top.equalTo(certLab.snp.bottom)
            make.bottom.equalTo(-15.w)
        }
        
        infoBgView.setNeedsLayout()
        infoBgView.layoutIfNeeded()
        infoBgView.setCornerRadii(topLeft: 8.w, topRight: 8.w, bottomLeft: 20.w, bottomRight: 20.w)
        
        let key1 = UILabel()
        key1.text = "Full Name:"
        key1.font = .systemFont(ofSize: 12.s)
        infoBgView.addSubview(key1)
        key1.snp.makeConstraints { make in
            make.top.equalTo(15.w)
            make.left.equalTo(15.w)
            make.height.equalTo(20.w)
        }
        
        let key2 = UILabel()
        key2.text = "ID NO.:"
        key2.font = .systemFont(ofSize: 12.s)
        infoBgView.addSubview(key2)
        key2.snp.makeConstraints { make in
            make.top.equalTo(key1.snp.bottom).offset(15.w)
            make.left.equalTo(15.w)
            make.height.equalTo(20.w)
        }
        
        let key3 = UILabel()
        key3.text = "Date of Birth:"
        key3.font = .systemFont(ofSize: 12.s)
        infoBgView.addSubview(key3)
        key3.snp.makeConstraints { make in
            make.top.equalTo(key2.snp.bottom).offset(15.w)
            make.left.equalTo(15.w)
            make.height.equalTo(20.w)
            make.bottom.equalTo(-15.w)
        }
        
        nameLab.text = ""
        nameLab.font = .systemFont(ofSize: 14.s, weight: .bold)
        nameLab.textAlignment = .right
        infoBgView.addSubview(nameLab)
        nameLab.snp.makeConstraints { make in
            make.top.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.left.greaterThanOrEqualTo(key1.snp.right).offset(20.w)
            make.height.equalTo(20.w)
        }
        
        idLab.text = ""
        idLab.font = .systemFont(ofSize: 14.s, weight: .bold)
        idLab.textAlignment = .right
        infoBgView.addSubview(idLab)
        idLab.snp.makeConstraints { make in
            make.top.equalTo(nameLab.snp.bottom).offset(15.w)
            make.right.equalTo(-15.w)
            make.height.equalTo(20.w)
        }
        
        dateLab.text = ""
        dateLab.font = .systemFont(ofSize: 14.s, weight: .bold)
        dateLab.textAlignment = .right
        infoBgView.addSubview(dateLab)
        dateLab.snp.makeConstraints { make in
            make.top.equalTo(idLab.snp.bottom).offset(15.w)
            make.right.equalTo(-15.w)
            make.height.equalTo(20.w)
        }
    }
    
    @objc func continueBtnClick() {
        NextStep.shared.next(id: self.id)
    }
}
