//
//  ProductViewController.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/17.
//

import UIKit
import Kingfisher

class ProductViewController: BaseViewController {
    
    let bgImg = UIImageView()
    let moneyLab = GradientTextLabel()
    let descLab = UILabel()
    
    let stackView = UIStackView()
    
    let bottomView = UIView()
    let applyBtn = UIButton()
    
    var dataList: [ProductSupremeModel] = []
    var model: ProductDetailModel?
    
    var id: String!
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        getData()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        
        ReportUtils.shared.reportDeviceInfo()
    }
    
    override func refreshData() {
        getData()
    }
    
    func getData() {
        NetworkManager.shared.post(path: "/ppl/stick", parameters: [
            "ruyan": id,
            "slash": confusionString,
            "marked": confusionString
        ]) { (result: ZBHttpResult<ProductDetailModel>?, error: Error?) in
            self.scrollView.refreshControl?.endRefreshing()
            if let result = result, result.yu == "0" {
                if result.concerned?.spewed != 200 {
                    let vc = WebViewController()
                    vc.url = encoding(url: addCommomParams(result.concerned?.accurate ?? ""))
                    self.navigationController?.pushAndKeepOnlyRoot(vc)
                } else {
                    NextStep.shared.model = result.concerned
                    self.model = result.concerned
                    self.titleLab.text = self.model?.initially?.vibrated
                    self.dataList = result.concerned?.supreme ?? []
                    self.refreshView()
                }
            }
        }
    }
    
    func refreshView() {
        UIView.performWithoutAnimation {
            if let descendant = self.model?.initially?.descendant {
                moneyLab.text = descendant.contains("₱") ? descendant : "₱\(descendant)"
            }
            descLab.text = isEmptyStr(self.model?.initially?.summoned) ? "Large loans are waiting for you" : self.model?.initially?.summoned
            
            for subView in stackView.arrangedSubviews {
                stackView.removeArrangedSubview(subView)
            }
        }
        
        dataList.forEach { e in
            let item = ProductItemView()
            item.model = e
            item.onTap = { [weak self] model in
                guard let self = self, let model = model else {
                    return
                }
                if model.ordinary == 0 { // 未完成
                    self.applyBtnClick()
                } else {
                    //public身份证人脸认证，personal个人信息，job工作信息，ext联系人，bank银行卡
                    self.jumpVCByType(hymns: model.hymns ?? "", isFinish: true)
                }
            }
            stackView.addArrangedSubview(item)
        }
    }
    
    func getPublickData() { // 人脸认证信息
        NetworkManager.shared.get(path: "/ppl/immigrant", parameters: [
            "ruyan": self.id!,
            "technique": confusionString
        ]) { (result: ZBHttpResult<IdentityVerificationModel>?, error: Error?) in
            if let result = result, result.yu == "0" {
                if result.concerned?.create?.ordinary == 0 {
                    let vc = AuthMethodVC()
                    vc.id = self.id
                    vc.model = result.concerned
                    self.navigationController?.pushViewController(vc, animated: true)
                } else if result.concerned?.create?.ordinary == 1, result.concerned?.throne == 0 {
                    let vc = AuthIDCardVC()
                    vc.id = self.id
                    vc.type = result.concerned?.create?.firmament ?? ""
                    self.navigationController?.pushViewController(vc, animated: true)
                } else if result.concerned?.create?.ordinary == 1, result.concerned?.throne == 1 {
                    let vc = AuthIDResultVC()
                    vc.id = self.id
                    self.navigationController?.pushViewController(vc, animated: true)
                }
            }
        }
    }
    
    @objc func applyBtnClick() {
        NextStep.shared.next(id: self.id)
    }
    
    func jumpVCByType(hymns: String, isFinish: Bool) {
        if hymns == "goworkf" {
            self.getPublickData()
        } else if hymns == "goworkg" {
            let vc = InfoViewController()
            vc.id = self.id
            vc.isFinish = isFinish
            self.navigationController?.pushViewController(vc, animated: true)
        } else if hymns == "goworkh" {
            let vc = WorkViewController()
            vc.id = self.id
            vc.isFinish = isFinish
            self.navigationController?.pushViewController(vc, animated: true)
        } else if hymns == "goworki" {
            let vc = ContactViewController()
            vc.id = self.id
            vc.isFinish = isFinish
            self.navigationController?.pushViewController(vc, animated: true)
        } else if hymns == "goworkj" {
            let vc = BankViewController()
            vc.id = self.id
            vc.isFinish = isFinish
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    func setupUI() {
        isDarkStatusBar = false
        backButtonStyle = .white
        titleLab.textColor = .white
        title = "Product Details"
        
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
        
        applyBtn.setTitle("Apply for a loan", for: .normal)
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
        
        bgImg.image = UIImage(named: "bg_product")
        contentView.addSubview(bgImg)
        bgImg.snp.makeConstraints { make in
            make.left.top.right.equalToSuperview()
            make.height.equalTo(388.5.w)
        }
        
        moneyLab.gradientColors = [ UIColor(hexString: "#E7FDFF"),UIColor(hexString: "#B9EFFF")]
        moneyLab.font = .systemFont(ofSize: 64.s, weight: .heavy)
        moneyLab.textAlignment = .center
        bgImg.addSubview(moneyLab)
        moneyLab.snp.makeConstraints { make in
            make.top.equalTo(85.w)
            make.centerX.equalToSuperview()
            make.height.equalTo(84.s)
        }
        
        descLab.font = .systemFont(ofSize: 16.s, weight: .medium)
        descLab.textColor = UIColor(hexString: "#1762BD")
        descLab.textAlignment = .center
        bgImg.addSubview(descLab)
        descLab.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(158.w)
            make.height.equalTo(30.w)
        }
        
        stackView.axis = .vertical
        stackView.distribution = .fillProportionally
        stackView.alignment = .fill
        stackView.spacing = 10.w
        contentView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.bottom.lessThanOrEqualTo(-15.w)
            make.top.equalTo(286.w)
        }
        
        view.bringSubviewToFront(navView)
    }
}

typealias ProductItemTap = (ProductSupremeModel?) -> ()

class ProductItemView: UIView {
    let iconImg = UIImageView()
    let titleLab = UILabel()
    let goImg = UIImageView()
    var onTap: ProductItemTap?
    
    var model: ProductSupremeModel? {
        didSet {
            if isEmptyStr(model?.realm) {
                iconImg.image = UIImage(named: "ic_\(model?.hymns ?? "")")
            } else {
                iconImg.kf.setImage(with: URL(string: model?.realm ?? ""), placeholder: UIImage(named: "ic_\(model?.hymns ?? "")"))
            }
            titleLab.text = model?.injected
            goImg.image = UIImage(named: model?.ordinary == 1 ? "ic_product_finish" : "ic_product_go")
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .white
        layer.cornerRadius = 12.w
        layer.masksToBounds = true
        
        iconImg.layer.cornerRadius = 24.w
        iconImg.layer.masksToBounds = true
        addSubview(iconImg)
        iconImg.snp.makeConstraints { make in
            make.left.top.equalTo(15.w)
            make.bottom.equalTo(-15.w)
            make.width.height.equalTo(48.w)
        }
        
        goImg.image = UIImage(named: "ic_product_go")
        addSubview(goImg)
        goImg.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-15.w)
            make.width.height.equalTo(40.w)
        }
        
        titleLab.font = .systemFont(ofSize: 16.w, weight: .bold)
        addSubview(titleLab)
        titleLab.snp.makeConstraints { make in
            make.left.equalTo(iconImg.snp.right).offset(10.w)
            make.centerY.equalToSuperview()
            make.right.lessThanOrEqualTo(goImg.snp.left).offset(-10.w)
        }
        
        let tap = UITapGestureRecognizer.init(target: self, action: #selector(tapClick))
        addGestureRecognizer(tap)
    }
    
    @objc func tapClick() {
        onTap?(model)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
