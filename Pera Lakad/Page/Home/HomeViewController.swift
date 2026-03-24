//
//  HomeViewController.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/14.
//

import UIKit
import SnapKit
import Kingfisher

class HomeViewController: BaseViewController {
    
    let stackView = UIStackView()
    
    let bgImg = UIImageView()
    let moneyLab = GradientTextLabel()
    let descLab = UILabel()
    let daysLab = UILabel()
    let rateLab = UILabel()
    let applyLab = GradientTextLabel()
    
    let bigView = UIView()
    let bigImg1 = UIImageView()
    let bigImg2 = UIImageView()
    
    let smallView = UIView()
    let noticeView = UIView()
    let noticeLab = TextCarouselView()
    
    let productView = UIView()
    
    var noticeViewHeightCons: Constraint?
    var productViewTopCons: Constraint?
    
    var isBig = false
    
    var model: HomeModel?
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        getData()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        noticeLab.stopTimer()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        
        _ = AddressUtils.shared
    }
    
    func getData() {
        NetworkManager.shared.get(path: "/ppl/looked", parameters: [
            "crowned": confusionString,
            "level": confusionString
        ]) { (result: ZBHttpResult<HomeModel>?, error: Error?) in
            self.scrollView.refreshControl?.endRefreshing()
            if let result = result, result.yu == "0" {
                self.model = result.concerned
                if let model = self.model {
                    self.isBig = model.higher?.foundation == "goworkb"
                    self.refreshView()
                }
            }
        }
    }
    
    override func refreshData() {
        getData()
    }
    
    func setupUI() {
        navView.isHidden = true
        isDarkStatusBar = false
        view.backgroundColor = .primary
        
        setupRefreshControl()
        
        scrollView.snp.remakeConstraints { make in
            make.left.top.right.equalToSuperview()
            make.bottom.equalTo(-ScreenUtils.tabBarTotalHeight)
        }
        contentView.snp.remakeConstraints { make in
            make.edges.equalTo(scrollView)
            make.width.equalTo(scrollView)
            make.height.greaterThanOrEqualTo(ScreenUtils.screenHeight - ScreenUtils.tabBarTotalHeight)
        }
        
        stackView.axis = .vertical
        stackView.distribution = .fillProportionally
        stackView.alignment = .fill
        contentView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.left.top.right.equalToSuperview()
            make.bottom.lessThanOrEqualTo(0)
        }
        
        bgImg.image = UIImage(named: "bg_home")
        stackView.addArrangedSubview(bgImg)
        bgImg.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(420.w)
        }
        let applyTap = UITapGestureRecognizer(target: self, action: #selector(applyTapClick))
        bgImg.isUserInteractionEnabled = true
        bgImg.addGestureRecognizer(applyTap)
        
        let logoLab = UILabel()
        logoLab.text = "Billease"
        logoLab.font = UIFont(name: "Poppins", size: 18.s)
        logoLab.textColor = .white
        bgImg.addSubview(logoLab)
        
        let logoImg = UIImageView()
        logoImg.image = UIImage(named: "ic_home_logo")
        logoImg.layer.cornerRadius = 4.w
        logoImg.layer.borderWidth = 1
        logoImg.layer.borderColor = UIColor.white.cgColor
        logoImg.layer.masksToBounds = true
        bgImg.addSubview(logoImg)
        logoLab.snp.makeConstraints { make in
            make.centerX.equalToSuperview().offset(20.w)
            make.top.equalTo(44.w)
            make.height.equalTo(44.w)
        }
        logoImg.snp.makeConstraints { make in
            make.centerY.equalTo(logoLab)
            make.right.equalTo(logoLab.snp.left).offset(-10.w)
            make.width.height.equalTo(32.w)
        }
        
        moneyLab.gradientColors = [ UIColor(hexString: "#E7FDFF"),UIColor(hexString: "#B9EFFF")]
        moneyLab.font = .systemFont(ofSize: 64.s, weight: .heavy)
        moneyLab.text = ""
        moneyLab.textAlignment = .center
        bgImg.addSubview(moneyLab)
        moneyLab.snp.makeConstraints { make in
            make.top.equalTo(logoLab.snp.bottom).offset(-5.w)
            make.centerX.equalToSuperview()
            make.height.equalTo(84.s)
        }
        
        descLab.text = ""
        descLab.font = .systemFont(ofSize: 16.s, weight: .medium)
        descLab.textColor = UIColor(hexString: "#1762BD")
        descLab.textAlignment = .center
        bgImg.addSubview(descLab)
        descLab.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(166.w)
            make.height.equalTo(30.w)
        }
        
//        let dayKey = UILabel()
//        dayKey.text = "Day"
//        dayKey.textColor = .white
//        dayKey.textAlignment = .center
//        dayKey.font = .systemFont(ofSize: 12.s, weight: .medium)
//        bgImg.addSubview(dayKey)
//        dayKey.snp.makeConstraints { make in
//            make.bottom.equalTo(-26.w)
//            make.width.equalTo(74.w)
//            make.left.equalTo(30.w)
//        }
//        
//        daysLab.text = "--"
//        daysLab.textColor = .white
//        daysLab.font = .systemFont(ofSize: 16.s, weight: .medium)
//        daysLab.textAlignment = .center
//        bgImg.addSubview(daysLab)
//        daysLab.snp.makeConstraints { make in
//            make.bottom.equalTo(dayKey.snp.top).offset(-2.w)
//            make.width.equalTo(dayKey)
//            make.left.equalTo(dayKey)
//        }
//        
//        let rateKey = UILabel()
//        rateKey.text = "/Day"
//        rateKey.textColor = .white
//        rateKey.textAlignment = .center
//        rateKey.font = .systemFont(ofSize: 12.s, weight: .medium)
//        bgImg.addSubview(rateKey)
//        rateKey.snp.makeConstraints { make in
//            make.bottom.equalTo(-26.w)
//            make.width.equalTo(74.w)
//            make.right.equalTo(-30.w)
//        }
//        
//        rateLab.text = "--%"
//        rateLab.textColor = .white
//        rateLab.font = .systemFont(ofSize: 16.s, weight: .medium)
//        rateLab.textAlignment = .center
//        bgImg.addSubview(rateLab)
//        rateLab.snp.makeConstraints { make in
//            make.bottom.equalTo(rateKey.snp.top).offset(-2.w)
//            make.width.equalTo(rateKey)
//            make.right.equalTo(rateKey)
//        }
        
        applyLab.gradientColors = [
            UIColor(hexString: "#0061FA"),
            UIColor(hexString: "#0061FA")
        ]
        applyLab.font = .systemFont(ofSize: 24.s, weight: .bold)
        applyLab.text = ""
        applyLab.textAlignment = .center
        bgImg.addSubview(applyLab)
        applyLab.snp.makeConstraints { make in
            make.bottom.equalTo(-52.w)
            make.centerX.equalToSuperview()
        }
        
        stackView.addArrangedSubview(bigView)
        
        bigImg1.image = UIImage(named: "bg_home_big1")
        bigView.addSubview(bigImg1)
        bigImg1.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.width.equalTo(345.w)
            make.height.equalTo(433.w)
            make.top.equalTo(0)
        }
        
        
        bigImg2.image = UIImage(named: "bg_home_big2")
        bigView.addSubview(bigImg2)
        bigImg2.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.width.equalTo(348.w)
            make.height.equalTo(259.w)
            make.top.equalTo(bigImg1.snp.bottom).offset(15.w)
            make.bottom.equalTo(-20.w)
        }
        bigImg2.isUserInteractionEnabled = true
        let seeMoreTap = UITapGestureRecognizer(target: self, action: #selector(seeMoreTap(_:)))
        bigImg2.addGestureRecognizer(seeMoreTap)
        
        stackView.addArrangedSubview(smallView)
        
        noticeView.backgroundColor = UIColor(hexString: "#408EFE")
        noticeView.layer.masksToBounds = true
        noticeView.layer.cornerRadius = 8.w
        smallView.addSubview(noticeView)
        noticeView.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.top.equalTo(0)
            noticeViewHeightCons = make.height.equalTo(30.w).constraint
        }
        
        let noticeTap = UITapGestureRecognizer(target: self, action: #selector(noticeTapClick))
        noticeView.addGestureRecognizer(noticeTap)
        
        let noticeImg = UIImageView()
        noticeImg.image = UIImage(named: "ic_notice")
        noticeView.addSubview(noticeImg)
        noticeImg.snp.makeConstraints { make in
            make.width.equalTo(24.w)
            make.height.equalTo(22.w)
            make.left.equalTo(8.w)
            make.centerY.equalToSuperview()
        }
        
        let lineView = UIView()
        lineView.backgroundColor = .white
        lineView.layer.cornerRadius = 1
        lineView.layer.masksToBounds = true
        noticeView.addSubview(lineView)
        lineView.snp.makeConstraints { make in
            make.left.equalTo(noticeImg.snp.right).offset(6.w)
            make.width.equalTo(2)
            make.height.equalTo(20.w)
            make.centerY.equalToSuperview()
        }
        
        let noticeGoImg = UIImageView()
        noticeGoImg.image = UIImage(named: "ic_go")?.withTintColor(.white)
        noticeView.addSubview(noticeGoImg)
        noticeGoImg.snp.makeConstraints { make in
            make.right.equalTo(-10.w)
            make.centerY.equalToSuperview()
            make.width.equalTo(16.w)
            make.height.equalTo(14.w)
        }
        
        noticeLab.textFont = .systemFont(ofSize: 12.w, weight: .medium)
        noticeLab.textColor = .white
        noticeView.addSubview(noticeLab)
        noticeLab.snp.makeConstraints { make in
            make.left.equalTo(lineView.snp.right).offset(6.w)
            make.height.equalTo(20.w)
            make.centerY.equalToSuperview()
            make.right.lessThanOrEqualTo(noticeGoImg.snp.left).offset(-10.w)
        }
        
        productView.layer.cornerRadius = 12.w
        productView.layer.masksToBounds = true
        productView.backgroundColor = .white
        smallView.addSubview(productView)
        productView.snp.makeConstraints { make in
            productViewTopCons = make.top.equalTo(noticeView.snp.bottom).offset(35.w).constraint
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.bottom.equalTo(-20.w)
        }
        
        let smallTitleImg = UIImageView()
        smallTitleImg.image = UIImage(named: "bg_home_tip")
        smallView.addSubview(smallTitleImg)
        smallTitleImg.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(productView.snp.top).offset(-20.w)
            make.width.equalTo(244.w)
            make.height.equalTo(40.w)
        }
        
        let smallTitleLab = UILabel()
        smallTitleLab.text = "Recommended products"
        smallTitleLab.textColor = .white
        smallTitleLab.font = .systemFont(ofSize: 16.s, weight: .bold)
        smallTitleLab.textAlignment = .center
        smallTitleImg.addSubview(smallTitleLab)
        smallTitleLab.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalTo(-6.w)
        }
        
        smallView.isHidden = true
        bigView.isHidden = true
    }
    
    func buildProductItem(index: Int) -> UIView {
        let itemModel = self.model?.extracts?.haha?[index - 100]
        let item = UIView()
        item.tag = index
        item.layer.cornerRadius = 20.w
        item.layer.masksToBounds = true
        item.layer.borderWidth = 2
        item.layer.borderColor = UIColor.primary.cgColor
        item.backgroundColor = UIColor(hexString: "#DFEBFF")
        
        let iconImg = UIImageView()
        iconImg.layer.masksToBounds = true
        iconImg.layer.cornerRadius = 29.w
        iconImg.backgroundColor = .black
        item.addSubview(iconImg)
        iconImg.snp.makeConstraints { make in
            make.top.left.equalTo(15.w)
            make.width.height.equalTo(58.w)
            make.bottom.equalTo(-27.w)
        }
        iconImg.kf.setImage(with: URL(string: itemModel?.tablet ?? ""))
        
        let goImg = UIImageView()
        goImg.image = UIImage(named: "ic_big_go")
        item.addSubview(goImg)
        goImg.snp.makeConstraints { make in
            make.right.equalTo(-15.w)
            make.centerY.equalToSuperview()
            make.width.height.equalTo(40.w)
        }
        
        let moneyLab = UILabel()
        moneyLab.text = "₱\(itemModel?.basic ?? "")"
        moneyLab.textColor = .primary
        moneyLab.font = .systemFont(ofSize: 32.s, weight: .bold)
        item.addSubview(moneyLab)
        moneyLab.snp.makeConstraints { make in
            make.left.equalTo(iconImg.snp.right).offset(10.w)
            make.centerY.equalToSuperview()
            make.right.lessThanOrEqualTo(goImg.snp.left).offset(-10.w)
        }
        
        let keyLab = UILabel()
        keyLab.text = itemModel?.lips
        keyLab.font = .systemFont(ofSize: 12.s)
        item.addSubview(keyLab)
        keyLab.snp.makeConstraints { make in
            make.left.equalTo(iconImg.snp.right).offset(10.w)
            make.bottom.equalTo(moneyLab.snp.top)
            make.right.lessThanOrEqualTo(goImg.snp.left).offset(-10.w)
        }
        
        let rateLab = UILabel()
        rateLab.text = "\(itemModel?.sheathing ?? "")/day"
        rateLab.font = .systemFont(ofSize: 12.s)
        rateLab.textColor = .secondaryText
        item.addSubview(rateLab)
        rateLab.snp.makeConstraints { make in
            make.left.equalTo(iconImg.snp.right).offset(10.w)
            make.top.equalTo(moneyLab.snp.bottom)
            make.right.lessThanOrEqualTo(goImg.snp.left).offset(-10.w)
        }
        
        let nameView = GradientView()
        nameView.gradientColors = [
            UIColor(hexString: "#E49B00"),
            UIColor(hexString: "#DC5800")
        ]
        nameView.layer.cornerRadius = 6.w
        nameView.layer.masksToBounds = true
        item.addSubview(nameView)
        nameView.snp.makeConstraints { make in
            make.centerX.equalTo(iconImg.snp.centerX)
            make.centerY.equalTo(iconImg.snp.bottom)
        }
        
        let nameLab = UILabel()
        nameLab.text = itemModel?.vibrated
        nameLab.textColor = .white
        nameLab.font = .systemFont(ofSize: 10.s, weight: .medium)
        nameView.addSubview(nameLab)
        nameLab.snp.makeConstraints { make in
            make.left.equalTo(4.w)
            make.top.equalTo(2.w)
            make.bottom.equalTo(-2.w)
            make.right.equalTo(-4.w)
        }
        
        item.isUserInteractionEnabled = true
        let tap = UITapGestureRecognizer(target: self, action: #selector(productTapClick(_:)))
        item.addGestureRecognizer(tap)
        return item
    }
    
    func refreshView() {
        UIView.performWithoutAnimation {
            self.bigView.isHidden = !self.isBig
            self.smallView.isHidden = self.isBig
            
            if !isEmptyList(self.model?.higher?.haha), let haha = self.model?.higher?.haha?.first {
                self.moneyLab.text = haha.roared
                self.descLab.text = haha.lips
                self.applyLab.text = haha.recognizing
                self.daysLab.text = haha.shall?.replacingOccurrences(of: " ", with: "").replacingOccurrences(of: "Day", with: "")
                self.rateLab.text = haha.slaying?.replacingOccurrences(of: "/Day", with: "")
            }
            
            if !self.isBig {
                self.refreshProductView()
                if isEmptyList(self.model?.swordsmanship?.haha) {
                    noticeViewHeightCons?.update(offset: 0)
                    productViewTopCons?.update(offset: 27.w)
                    noticeView.isHidden = true
                    noticeLab.stopTimer()
                } else {
                    noticeViewHeightCons?.update(offset: 30.w)
                    productViewTopCons?.update(offset: 35.w)
                    noticeView.isHidden = false
                    noticeLab.textList = self.model?.swordsmanship?.haha?.map {
                        $0.lan
                    } as! [String]
                    noticeLab.startTimer()
                }
            } else {
                bigImg1.isHidden = self.model?.bestow == 0
                bigImg2.isHidden = bigImg1.isHidden
            }
        }
    }
    
    func refreshProductView() {
        productView.subviews.forEach { subView in
            subView.removeFromSuperview()
        }
        let dataList = self.model?.extracts?.haha ?? []
        for i in 0..<dataList.count {
            let item = buildProductItem(index: 100 + i)
            productView.addSubview(item)
            if i == 0 {
                item.snp.makeConstraints { make in
                    make.top.equalTo(35.w)
                    make.left.equalTo(15.w)
                    make.right.equalTo(-15.w)
                }
            } else {
                let lastItem = productView.viewWithTag(100 + i - 1)
                
                item.snp.makeConstraints { make in
                    make.left.equalTo(15.w)
                    make.right.equalTo(-15.w)
                    make.top.equalTo(lastItem?.snp.bottom ?? productView).offset(10.w)
                }
            }
        }
        if dataList.count > 0 {
            let lastItem = productView.viewWithTag(100 + dataList.count - 1)
            lastItem?.snp.makeConstraints { make in
                make.bottom.equalTo(-15.w)
            }
        }
    }
    
    func showDialog() {
        let alert = UIAlertController(title: "Title", message: "Please enable the location permission", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { action in
            if let url = URL(string: UIApplication.openSettingsURLString) {
                if UIApplication.shared.canOpenURL(url) {
                    UIApplication.shared.open(url, options: [:], completionHandler: nil)
                }
            }
        }))
        present(alert)
    }
    
    func checkLocationPermiss(completion: @escaping (Bool) -> Void) {
        LocationPermissionManager.shared.checkAndRequestLocationPermission { result in
            if !result && self.model?.letting == 1 {
                self.showDialog()
            }
            completion(result)
            if (result) {
                ReportUtils.shared.reportAddress();
            }
        }
    }
    
    @objc func applyTapClick() {
        checkLocationPermiss {[weak self] result in
            // 1强制
            if self?.model?.letting == 1 && !result {
                return
            }
            self?.getProductUrl(id: "\(self?.model?.higher?.haha?.first?.revealing ?? 0)")
        }
    }
    
    @objc func noticeTapClick() {
        checkLocationPermiss {[weak self] result in
            // 1强制
            if self?.model?.letting == 1 && !result {
                return
            }
            let url = self?.model?.swordsmanship?.haha?[self?.noticeLab.currentIndex ?? 0].accurate ?? ""
            pushNativeOrH5(url: url)
        }
    }
    
    @objc func productTapClick(_ tap:UIGestureRecognizer) {
        let index = tap.view!.tag - 100
        checkLocationPermiss {[weak self] result in
            // 1强制
            if self?.model?.letting == 1 && !result {
                return
            }
            self?.getProductUrl(id: "\(self?.model?.extracts?.haha?[index].revealing ?? 0)")
        }
    }
    
    @objc func seeMoreTap(_ tap:UIGestureRecognizer) {
        // 获取点击在当前视图中的位置
        let tapLocation = tap.location(in: bigImg2)
        
        // 计算可点击区域（右上角）
        let clickableWidth = 84.w
        let clickableHeight = 30.w
        
        // 右上角区域：x在[maxX - clickableWidth, maxX]，y在[0, clickableHeight]
        let isInCornerArea = tapLocation.x >= (bigImg2.bounds.maxX - clickableWidth)
        && tapLocation.y <= clickableHeight
        if isInCornerArea {
            navigationController?.pushViewController(QuestionsViewController(), animated: true)
        }
    }
    
    func getProductUrl(id: String) {
        print(UserManager.shared.userId)
        NetworkManager.shared.post(path: "/ppl/something", parameters: [
            "ruyan": id,
            "elder": confusionString,
            "covering": confusionString
        ]) { (result: ZBHttpResult<ProductInfoModel>?, error: Error?) in
            if let result = result, result.yu == "0" {
                if result.concerned?.spewed == 200 {
                    pushNativeOrH5(url: result.concerned?.accurate ?? "")
                } else {
                    let vc = WebViewController()
                    vc.url = encoding(url: addCommomParams(result.concerned?.accurate ?? ""))
                    self.navigationController?.pushViewController(vc, animated: true)
                }
            }
        }
    }
}
