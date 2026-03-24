//
//  AuthMethodViewController.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/17.
//

import UIKit

class AuthMethodVC: BaseViewController {

    var id: String!
    var model: IdentityVerificationModel?
    var dataList: [[String]] = []
    var tableView: UITableView!
    
    var startTime: String = ""
    var endTime: String = ""
    
    override func backBtnClick() {
        SkipDialog.show { [weak self] in
            self?.navigationController?.popToViewController(ofType: ProductViewController.self)
        } confirmTap: {
            
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        
        dataList = model?.emperor ?? []
        tableView.reloadData()
        
        startTime = "\(Date().timeIntervalSince1970)"
    }
    
    func setupUI() {
        scrollView.isHidden = true
        title = "E-KYC"
        
        tableView = UITableView(frame: .zero, style: .grouped)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.backgroundColor = .clear
        tableView.rowHeight = UITableView.automaticDimension
        tableView.separatorStyle = .none
        tableView.contentInsetAdjustmentBehavior = .never
        tableView.register(AuthMethodItem.self, forCellReuseIdentifier: String(describing: AuthMethodItem.self))
        if #available(iOS 15.0, *) {
            tableView.sectionHeaderTopPadding = 0 // 消除顶部额外间距
        }
        view.addSubview(tableView)
        tableView.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
            make.bottom.equalToSuperview()
            make.top.equalTo(navView.snp.bottom)
        }
    }
}

extension AuthMethodVC: UITableViewDelegate, UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return dataList.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return dataList[section].count
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 40.w
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let view = UIView()
        view.backgroundColor = .clear
        view.frame = CGRectMake(0, 0, tableView.frame.width, 40.w)
        let lab = UILabel()
        lab.text = section == 0 ? "Recommended ID Type" : "Other options"
        lab.font = .systemFont(ofSize: 16.s, weight: .bold)
        lab.frame = CGRectMake(15.w, 0, 300.w, 35.w)
        view.addSubview(lab)
        return view
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: AuthMethodItem = tableView.dequeueReusableCell(withIdentifier: String(describing: AuthMethodItem.self), for: indexPath) as! AuthMethodItem
        cell.titleLab.text = dataList[indexPath.section][indexPath.row]
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        endTime = "\(Date().timeIntervalSince1970)"
        ReportUtils.shared.reportPoint(productId: id, type: "2", beginTime: startTime, endTime: endTime)
        
        let vc = AuthIDCardVC()
        vc.id = self.id
        vc.type = self.dataList[indexPath.section][indexPath.row]
        navigationController?.pushViewController(vc, animated: true)
    }
}

class AuthMethodItem: UITableViewCell {
    
    let bgView = UIView()
    let titleLab = UILabel()
    let goImg = UIImageView()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        backgroundColor = .clear
        
        bgView.backgroundColor = .white
        bgView.layer.masksToBounds = true
        bgView.layer.cornerRadius = 20.w
        contentView.addSubview(bgView)
        bgView.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.top.equalToSuperview()
            make.bottom.equalTo(-15.w)
            make.height.equalTo(55.w)
        }
        
        goImg.image = UIImage(named: "ic_arrow")
        bgView.addSubview(goImg)
        goImg.snp.makeConstraints { make in
            make.right.equalTo(-15.w)
            make.centerY.equalToSuperview()
            make.width.equalTo(8.w)
            make.height.equalTo(15.w)
        }
        
        titleLab.text = "PRC ID"
        titleLab.font = .systemFont(ofSize: 14.s)
        bgView.addSubview(titleLab)
        titleLab.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.centerY.equalToSuperview()
            make.right.lessThanOrEqualTo(goImg.snp.left).offset(-10.w)
        }
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

