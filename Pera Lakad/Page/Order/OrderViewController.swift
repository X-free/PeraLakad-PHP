//
//  OrderViewController.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/14.
//

import UIKit

class OrderViewController: BaseViewController {
    
    let tabItems = [
        TabSwitchView.TabItem(title: "All", state: 4),
        TabSwitchView.TabItem(title: "Applying", state: 7),
        TabSwitchView.TabItem(title: "Repayment", state: 6),
        TabSwitchView.TabItem(title: "Finish", state: 5)
    ]
    var itemIndex = 0
    var dataList: [[OrderPalmsModel]] = [[],[],[],[]]
    var tableView: UITableView!
    
    var emptyView: UIImageView!
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        getData(index: itemIndex)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func getData(index: Int) {
        NetworkManager.shared.post(path: "/ppl/alaska", parameters: [
            "attracted": "\(tabItems[index].state)",
        ]) { (result: ZBHttpResult<OrderListRootModel>?, error: Error?) in
            self.tableView.refreshControl?.endRefreshing()
            if let result = result, result.yu == "0" {
                self.dataList[index] = result.concerned?.palms ?? []
                self.tableView.reloadData()
            }
        }
    }
    
    func setupUI() {
        navView.isHidden = true
        isDarkStatusBar = false
        scrollView.isHidden = true
        
        view.backgroundColor = .primary
        
        let tabSwitchView = TabSwitchView(tabItems: tabItems)
        tabSwitchView.backgroundColor = .white
        tabSwitchView.layer.cornerRadius = 12.w
        tabSwitchView.layer.masksToBounds = true
        tabSwitchView.didSelectTab = {[weak self] index in
            guard let self = self else {
                return
            }
            print("选中了第 \(index) 个标签，标题为：\(self.tabItems[index].title)")
            self.itemIndex = index
            self.getData(index: index)
        }
        view.addSubview(tabSwitchView)
        tabSwitchView.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.top.equalTo(56.w)
            make.right.equalTo(-15.w)
            make.height.equalTo(40.w)
        }
        
        tableView = UITableView(frame: .zero, style: .plain)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.backgroundColor = .clear
        tableView.rowHeight = UITableView.automaticDimension
        tableView.separatorStyle = .none
        tableView.register(OrderCell.self, forCellReuseIdentifier: String(describing: OrderCell.self))
        view.addSubview(tableView)
        tableView.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
            make.bottom.equalToSuperview()
            make.top.equalTo(tabSwitchView.snp.bottom).offset(10.w)
        }
        
        emptyView = UIImageView()
        emptyView.isUserInteractionEnabled = true
        emptyView.image = UIImage(named: "bg_empty")
        view.addSubview(emptyView)
        emptyView.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.width.equalTo(286.w)
            make.height.equalTo(297.w)
        }
        
        let applyBtn = UIButton()
        applyBtn.setTitle("Apply", for: .normal)
        applyBtn.setTitleColor(.white, for: .normal)
        applyBtn.titleLabel?.font = .systemFont(ofSize: 14.s, weight: .bold)
        applyBtn.layer.cornerRadius = 12.w
        applyBtn.layer.masksToBounds = true
        applyBtn.backgroundColor = .black
        applyBtn.addTarget(self, action: #selector(applyBtnClick), for: .touchUpInside)
        emptyView.addSubview(applyBtn)
        applyBtn.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.bottom.equalTo(-10.w)
            make.height.equalTo(44.w)
        }
        
        let emptyDescLab = UILabel()
        emptyDescLab.text = "There is no order at the moment.\nClick below to apply."
        emptyDescLab.numberOfLines = 0
        emptyDescLab.textAlignment = .center
        emptyDescLab.textColor = .lightText
        emptyDescLab.font = .systemFont(ofSize: 12.s)
        emptyView.addSubview(emptyDescLab)
        emptyDescLab.snp.makeConstraints { make in
            make.bottom.equalTo(applyBtn.snp.top).offset(-12.w)
            make.centerX.equalToSuperview()
        }
        
        let emptyTitleLab = UILabel()
        emptyTitleLab.text = "No orders currently"
        emptyTitleLab.font = .systemFont(ofSize: 16.s, weight: .medium)
        emptyTitleLab.textAlignment = .center
        emptyView.addSubview(emptyTitleLab)
        emptyTitleLab.snp.makeConstraints { make in
            make.bottom.equalTo(emptyDescLab.snp.top).offset(-4.w)
            make.centerX.equalToSuperview()
        }
        
        setupRefreshControl()
    }
    
    override func setupRefreshControl() {
        refreshControl = UIRefreshControl()
        refreshControl?.tintColor = .mainText
        refreshControl?.attributedTitle = NSAttributedString(string: "loading...") //
        refreshControl?.addTarget(self, action: #selector(refreshData), for: .valueChanged)
        tableView.refreshControl = refreshControl
    }
    
    @objc override func refreshData() {
        getData(index: itemIndex)
    }
    
    @objc func applyBtnClick() {
        let app: AppDelegate = UIApplication.shared.delegate as! AppDelegate
        let tabbar = app.window?.rootViewController as? MainTabBarController
        tabbar?.selectedIndex = 0
    }
    
}

extension OrderViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        emptyView.isHidden = dataList[itemIndex].count > 0
        return dataList[itemIndex].count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: OrderCell = tableView.dequeueReusableCell(withIdentifier: String(describing: OrderCell.self), for: indexPath) as! OrderCell
        cell.model = dataList[itemIndex][indexPath.row]
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print("点击 indexPath: \(indexPath)")
        let model = dataList[itemIndex][indexPath.row]
        pushNativeOrH5(url: model.behaviour?.zhu ?? "")
    }
}


