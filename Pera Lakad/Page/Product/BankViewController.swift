//
//  BankViewController.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/17.
//

import UIKit

class BankViewController: BaseViewController {
    var id: String!
    var isFinish: Bool = false
    
    let headerView = UIView()
    let authHeader = AuthHeader()
    
    let bottomView = BottomView()
    
    var currentView = BankFormView()
    
    var dataList: [FormBankListData] = []
    
    var itemList: [BankFormView] = []
    
    /// 类型
    var typeIndex = 0
    
    let typeView = BankTypeView()
    
    var startTime: String = ""
    var endTime: String = ""
    
    override func backBtnClick() {
        if !isFinish {
            SkipDialog.show { [weak self] in
                self?.navigationController?.popToViewController(ofType: ProductViewController.self)
            } confirmTap: {
                
            }
        } else {
            self.navigationController?.popToViewController(ofType: ProductViewController.self)
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        startTime = "\(Date().timeIntervalSince1970)"
        setupUI()
        getData()
        refreshHeader()
    }
    
    func getData() {
        NetworkManager.shared.post(path: "/ppl/gives", parameters: [
//            "ruyan": self.id,
            "sealed": "0",
            "genius": confusionString
        ]) { (result: ZBHttpResult<FormBankRootData>?, error: Error?) in
            if let result = result, result.yu == "0", let list = result.concerned?.consume {
                self.dataList = list
                self.refreshFormView()
            }
        }
    }
    
    func refreshFormView() {
        itemList.removeAll()
        for item in dataList {
            let inputItem = BankFormView()
            inputItem.dataList = item.consume
            itemList.append(inputItem)
        }
        typeView.setBtnTitles(dataList.map { $0.injected })
        refreshSelectFormView()
    }
    
    func refreshSelectFormView() {
        currentView.removeFromSuperview()
        if !itemList.isEmpty {
            currentView = typeIndex >= itemList.count ? itemList.first! : itemList[typeIndex]
        }
        contentView.addSubview(currentView)
        currentView.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.top.equalTo(headerView.snp.bottom).offset(15.w)
            make.bottom.lessThanOrEqualTo(-20.w)
        }
        typeView.index = typeIndex
        contentView.bringSubviewToFront(typeView)
    }
    
    func refreshHeader() {
        if let model = NextStep.shared.model, let supreme = model.supreme {
            var stepList: [ProductSupremeModel] = []
            for i in 0..<supreme.count {
                let item = supreme[i]
                if let hymns = item.hymns, hymns != "goworkf" {
                    stepList.append(item)
                }
            }
            var imageList: [UIImage?] = []
            var currentIndex = 0
            let currentHymns = "goworkj"
            for i in 0..<stepList.count {
                let item = stepList[i]
                if item.hymns == currentHymns {
                    currentIndex = i
                    self.title = item.injected ?? "Receiving Account"
                    imageList.append(UIImage(named: "ic_\(item.hymns ?? "")"))
                } else {
                    imageList.append(UIImage(named: "ic_\(item.hymns ?? "")_nor"))
                }
            }
            authHeader.setIcons(imageList)
            if currentIndex < authHeader.dashViews.count {
                authHeader.dashViews[currentIndex].dashColor = .primary
            }
        }
    }
    
    func setupUI() {
        title = "Receiving Account"
        
        bottomView.onTap = { [weak self] in
            self?.continueBtnClick()
        }
        view.addSubview(bottomView)
        bottomView.snp.makeConstraints { make in
            make.left.right.bottom.equalToSuperview()
            make.height.equalTo(80.w)
        }
        
        scrollView.snp.remakeConstraints { make in
            make.left.right.equalToSuperview()
            make.top.equalTo(navView.snp.bottom)
            make.bottom.equalTo(bottomView.snp.top)
        }
        contentView.backgroundColor = .bgColor
        contentView.snp.remakeConstraints { make in
            make.edges.equalTo(scrollView)
            make.width.equalTo(scrollView)
            make.height.greaterThanOrEqualTo(ScreenUtils.screenHeight - 80.w - ScreenUtils.navTotalHeight)
        }
        
        headerView.backgroundColor = .white
        headerView.layer.cornerRadius = 20.w
        headerView.layer.masksToBounds = true
        contentView.addSubview(headerView)
        headerView.snp.makeConstraints { make in
            make.top.equalTo(12.w)
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.height.equalTo(68.w)
        }
        headerView.addSubview(authHeader)
        authHeader.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.top.bottom.equalToSuperview()
        }
        
        typeView.onTap = { [weak self] index in
            self?.typeIndex = index
            self?.refreshSelectFormView()
        }
        contentView.addSubview(typeView)
        typeView.snp.makeConstraints { make in
            make.height.equalTo(29.w)
            make.left.equalTo(30.w)
            make.right.equalTo(-30.w)
            make.top.equalTo(headerView.snp.bottom).offset(30.w)
        }
        
    }
    
    @objc func continueBtnClick() {
        var params: [String: String] = [
            "ruyan": self.id,
            "firmament": "\(dataList[typeIndex].foundation ?? 1)",
        ]
        if let list = dataList[typeIndex].consume {
            for item in list {
                if item.mischief == MischiefType.select.rawValue {
                    if let foundation = item.foundation {
                        params[item.yu!] = foundation
                    }
                } else {
                    if let vary = item.vary {
                        params[item.yu!] = vary
                    }
                }
            }
        }
        NetworkManager.shared.post(path: "/ppl/running", parameters: params) { (result: ZBHttpResult<BaseModel>?, error: Error?) in
            if let result = result, result.yu == "0" {
                self.endTime = "\(Date().timeIntervalSince1970)"
                ReportUtils.shared.reportPoint(productId: self.id, type: "8", beginTime: self.startTime, endTime: self.endTime)
                NextStep.shared.next(id: self.id)
            }
        }
    }
}
