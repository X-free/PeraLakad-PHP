//
//  ContactViewController.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/17.
//

import UIKit
import Contacts

class ContactViewController: BaseViewController {
    
    var id: String!
    var isFinish: Bool = false
    
    let headerView = UIView()
    let authHeader = AuthHeader()
    
    let stackView = UIStackView()
    
    let bottomView = BottomView()
    
    var dataList: [ContactPalmModel] = []
    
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
        ContactPickerManager.shared.isReported = false
        ContactPickerManager.shared.isReporting = false
    }
    
    
    func getData() {
        NetworkManager.shared.post(path: "/ppl/fellow", parameters: [
            "ruyan": self.id,
            "sneered": confusionString,
        ]) { (result: ZBHttpResult<ContactRelationRootModel>?, error: Error?) in
            if let result = result, result.yu == "0" {
                if let list = result.concerned?.attacked?.palms {
                    self.dataList = list
                    self.refreshFormView()
                }
            }
        }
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
            let currentHymns = "goworki"
            for i in 0..<stepList.count {
                let item = stepList[i]
                if item.hymns == currentHymns {
                    currentIndex = i
                    self.title = item.injected ?? "Contact information"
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
    
    func refreshFormView() {
        stackView.arrangedSubviews.forEach { view in
            stackView.removeArrangedSubview(view)
        }
        for i in 0..<dataList.count {
            let item = dataList[i]
            let inputItem = ContackFormItem()
            inputItem.model = item
            stackView.addArrangedSubview(inputItem)
        }
    }
    
    func setupUI() {
        title = "Contact information"
        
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
        
        stackView.axis = .vertical
        stackView.distribution = .fillProportionally
        stackView.alignment = .fill
        stackView.spacing = 15.w
        contentView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.top.equalTo(headerView.snp.bottom).offset(15.w)
            make.bottom.lessThanOrEqualTo(-20.w)
        }
    }
    
    @objc func continueBtnClick() {
        var list: [[String: String]] = []
        for item in self.dataList {
            let p: [String: String] = [
                "gathered": item.gathered ?? "",
                "absolutely": item.absolutely ?? "",
                "spiritual": item.spiritual ?? "",
                "brandished": item.brandished ?? "",
            ]
            list.append(p)
        }
        let params: [String: String] = [
            "ruyan": self.id,
            "concerned": convertToJSONString(contacts: list) ?? "",
        ]
        
        NetworkManager.shared.post(path: "/ppl/utterly", parameters: params) { (result: ZBHttpResult<BaseModel>?, error: Error?) in
            if let result = result, result.yu == "0" {
                self.endTime = "\(Date().timeIntervalSince1970)"
                ReportUtils.shared.reportPoint(productId: self.id, type: "7", beginTime: self.startTime, endTime: self.endTime)
                NextStep.shared.next(id: self.id)
            }
        }
    }
    
    func convertToJSONString(contacts: [[String: String]]) -> String? {
        // 1. 将数组序列化为JSON Data
        guard let jsonData = try? JSONSerialization.data(
            withJSONObject: contacts,
            options: [] // 格式化输出，可选参数
        ) else {
            print("JSON序列化失败")
            return nil
        }
        
        // 2. 将Data转换为字符串
        guard let jsonString = String(data: jsonData, encoding: .utf8) else {
            print("Data转字符串失败")
            return nil
        }
        
        return jsonString
    }
}
