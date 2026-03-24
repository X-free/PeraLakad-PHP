//
//  AddressDialog.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/20.
//

import UIKit

class AddressItem: BaseModel {
    var yu: String?          // 编号
    var absolutely: String?  // 名称
    var revealing: Int?      // 层级标识
    var palms: [AddressItem]? // 下级列表
    var fingertips: String? // 上级编号（仅下级有）
}

typealias AddressBlock = (String) -> ()

class AddressDialog : UIView {
    
    let mainView = UIView()
    let bgView = UIView()
    
    let titleImg = UIImageView()
    let titleLab = UILabel()
    
    let contentView = UIView()
    
    let confirmBtn = UIButton()
    let closeBtn = UIButton()
    
    var closeTap: TapBlock?
    var confirmTap: AddressBlock?
    
    // 回调 - 返回选中的省市区完整路径
    var onSelected: (([AddressItem]) -> Void)?
    
    // 数据源（实际项目中可从JSON加载）
    private var provinces: [AddressItem] = []
    private var currentLevel: AddressLevel = .province // 当前层级
    
    // 当前选中路径（[省, 市, 区]）
    private var selectedPath: [AddressItem] = []
    
    // UI组件
    private let tabScrollView = UIScrollView()
    private let tabContainer = UIStackView()
    private let provinceTab = createTabButton()
    private let cityTab = createTabButton()
    private let districtTab = createTabButton()
    private let tabIndicator = UIView() // 选中Tab的高亮横线
    private let separator = UIView()
    private let tableView = UITableView()
    private let confirmButton = UIButton(type: .system)
    
    // 地址层级枚举
    enum AddressLevel {
        case province, city, district
        
        // 获取层级索引
        var index: Int {
            switch self {
            case .province: return 0
            case .city: return 1
            case .district: return 2
            }
        }
    }
    
    // 创建Tab按钮的工厂方法
    private static func createTabButton() -> UIButton {
        let button = UIButton(type: .system)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 16.s)
        button.contentEdgeInsets = UIEdgeInsets(top: 0, left: 15.w, bottom: 0, right: 15.w)
        return button
    }
    
    
    static func show(title: String, dataList:[AddressItem], defaultAddress: String?, closeTap: TapBlock?, confirmTap: AddressBlock?) {
        guard let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow }) else { return }
        let dialog = AddressDialog()
        dialog.closeTap = closeTap
        dialog.confirmTap = confirmTap
        dialog.provinces = dataList
        dialog.titleLab.text = title
        if let address = defaultAddress {
            var currentAddressList = address.components(separatedBy: "-")
            currentAddressList = currentAddressList.reversed()
            for item in dataList {
                if currentAddressList.count > 0, item.absolutely == currentAddressList.first {
                    dialog.selectedPath = [item]
                    for subItem in item.palms ?? [] {
                        if currentAddressList.count > 1, subItem.absolutely == currentAddressList[1] {
                            dialog.selectedPath = [dialog.selectedPath[0], subItem]
                            for ss in subItem.palms ?? [] {
                                if currentAddressList.count > 2, ss.absolutely == currentAddressList[2] {
                                    dialog.selectedPath = [dialog.selectedPath[0], dialog.selectedPath[1], ss]
                                    break
                                }
                            }
                            break
                        }
                    }
                    break
                }
            }
        }
        dialog.updateTabStates()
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
        
        titleLab.text = "Select address"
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
        
        bgView.addSubview(contentView)
        contentView.snp.makeConstraints { make in
            make.width.equalTo(325.w)
            make.height.equalTo(255.w)
            make.centerX.equalToSuperview()
            make.top.equalTo(45.w)
        }
        
        confirmBtn.titleLabel?.font = .systemFont(ofSize: 16.s, weight: .medium)
        confirmBtn.setTitle("Confirm", for: .normal)
        confirmBtn.setTitleColor(.white, for: .normal)
        confirmBtn.layer.cornerRadius = 29.w
        confirmBtn.layer.masksToBounds = true
        confirmBtn.backgroundColor = .black
        confirmBtn.addTarget(self, action: #selector(confirmBtnClick), for: .touchUpInside)
        bgView.addSubview(confirmBtn)
        confirmBtn.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.height.equalTo(58.w)
            make.bottom.equalTo(-15.w)
            make.top.equalTo(contentView.snp.bottom).offset(15.w)
        }
        
        setContentView()
        updateTabStates()
    }
    
    func setContentView() {
        // Tab滚动容器
        tabScrollView.showsHorizontalScrollIndicator = false
        contentView.addSubview(tabScrollView)
        tabScrollView.snp.makeConstraints { make in
            make.top.leading.trailing.equalToSuperview()
            make.height.equalTo(44.w)
        }
        
        // Tab按钮容器
        tabContainer.axis = .horizontal
        tabContainer.spacing = 0
        tabScrollView.addSubview(tabContainer)
        tabContainer.snp.makeConstraints { make in
            //            make.edges.equalToSuperview()
            make.left.equalTo(5.w)
            make.right.equalTo(-5.w)
            make.top.bottom.equalToSuperview()
            make.height.equalTo(tabScrollView)
        }
        
        // 添加Tab按钮
        [provinceTab, cityTab, districtTab].forEach { tab in
            tabContainer.addArrangedSubview(tab)
            tab.addTarget(self, action: #selector(tabTapped(_:)), for: .touchUpInside)
        }
        
        // Tab选中指示器
        tabIndicator.backgroundColor = .systemBlue
        contentView.addSubview(tabIndicator)
        tabIndicator.snp.makeConstraints { make in
            make.top.equalTo(tabScrollView.snp.bottom).offset(-1.w)
            make.height.equalTo(1.w)
            make.width.equalTo(60.w)
            make.centerX.equalTo(provinceTab)
        }
        
        // 分割线
        separator.backgroundColor = .black
        contentView.addSubview(separator)
        separator.snp.makeConstraints { make in
            make.top.equalTo(tabScrollView.snp.bottom)
            make.leading.trailing.equalToSuperview()
            make.height.equalTo(1)
        }
        
        //  tableView
        tableView.backgroundColor = .white
        contentView.addSubview(tableView)
        tableView.snp.makeConstraints { make in
            make.top.equalTo(separator.snp.bottom)
            make.leading.trailing.equalToSuperview()
            make.bottom.equalToSuperview()
        }
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "AddressCell")
        tableView.rowHeight = 50.w
        tableView.tableFooterView = UIView()
    }
    
    // 获取当前层级的数据列表
    private func currentDataList() -> [AddressItem] {
        switch currentLevel {
        case .province:
            return provinces
        case .city:
            return selectedPath.first?.palms ?? []
        case .district:
            return selectedPath.count > 1 ? selectedPath[1].palms ?? [] : []
        }
    }
    
    // 更新Tab状态和标题
    private func updateTabStates() {
        // 更新Tab标题
        UIView.performWithoutAnimation {
            provinceTab.setTitle(selectedPath.count > 0 ? selectedPath[0].absolutely : "Choose", for: .normal)
            cityTab.setTitle(selectedPath.count > 1 ? selectedPath[1].absolutely : "Choose", for: .normal)
            districtTab.setTitle(selectedPath.count > 2 ? selectedPath[2].absolutely : "Choose", for: .normal)
            
            let tabs = [provinceTab, cityTab, districtTab]
            
            tabs.enumerated().forEach { index, tab in
                let isSelected = index == currentLevel.index
                let isEnabled: Bool
                
                // 根据选择状态设置可用性
                switch index {
                case 0: // 省Tab
                    isEnabled = true
                case 1: // 市Tab
                    isEnabled = selectedPath.count > 0
                case 2: // 区Tab
                    isEnabled = selectedPath.count > 1
                default:
                    isEnabled = false
                }
                
                tab.isEnabled = isEnabled
                tab.titleLabel?.font = isSelected
                ? UIFont.systemFont(ofSize: 18.s, weight: .bold)
                : UIFont.systemFont(ofSize: 16.s)
                tab.setTitleColor(isSelected ? .systemBlue : (isEnabled ? .mainText : .systemGray3), for: .normal)
                
                // 更新指示器位置
                if isSelected {
                    tabIndicator.snp.remakeConstraints { make in
                        make.top.equalTo(tabScrollView.snp.bottom).offset(-1.w)
                        make.height.equalTo(1.w)
                        make.width.equalTo(tab.snp.width).offset(-24.w) // 减去内边距
                        make.centerX.equalTo(tab)
                    }
                }
            }
        }
        
        // 刷新表格数据
        tableView.reloadData()
    }
    
    // Tab点击事件
    @objc private func tabTapped(_ sender: UIButton) {
        switch sender {
        case provinceTab:
            currentLevel = .province
            updateTabStates()
        case cityTab where selectedPath.count > 0:
            currentLevel = .city
            updateTabStates()
        case districtTab where selectedPath.count > 1:
            currentLevel = .district
            updateTabStates()
        default:
            break
        }
    }
    
    // 确认选择
    @objc private func confirmBtnClick() {
        guard selectedPath.count >= 3 else {
            ProgressHUD.shared.showToast("Please select the complete address")
            return
        }
        onSelected?(selectedPath)
        
        let textArray = selectedPath.map { $0.absolutely ?? "" }
        let reversedArray = textArray.reversed()
        let selectedAddress = reversedArray.joined(separator: "-")
        confirmTap?(selectedAddress)
        removeFromSuperview()
    }
    
    
    @objc func closeBtnClick() {
        closeTap?()
        removeFromSuperview()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension AddressDialog : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return currentDataList().count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "AddressCell", for: indexPath)
        let item = currentDataList()[indexPath.row]
        
        cell.textLabel?.text = item.absolutely
        
        var isSelected = false
        
        // 显示选中状态
        switch currentLevel {
        case .province:
            isSelected = selectedPath.first?.absolutely == item.absolutely
        case .city:
            isSelected = selectedPath.count > 1 && selectedPath[1].absolutely == item.absolutely
        case .district:
            isSelected = selectedPath.count > 2 && selectedPath[2].absolutely == item.absolutely
        }
        cell.accessoryType = isSelected ? .checkmark : .none
        cell.textLabel?.textColor = isSelected ? .systemBlue : .secondaryText
        cell.textLabel?.font = isSelected ? .systemFont(ofSize: 16.s, weight: .medium) : .systemFont(ofSize: 16.s)
        
        cell.tintColor = .systemBlue
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let selectedItem = currentDataList()[indexPath.row]
        
        // 更新选中路径并重置下级
        switch currentLevel {
        case .province:
            // 选中省份，重置市和区
            selectedPath = [selectedItem]
            // 切换到市层级
            currentLevel = .city
            
        case .city:
            // 选中城市，重置区
            if selectedPath.count > 0 {
                // 保留省份，更新城市，移除区
                selectedPath = [selectedPath[0], selectedItem]
            }
            // 切换到区层级
            currentLevel = .district
            
        case .district:
            // 选中区，只更新区
            if selectedPath.count > 1 {
                if selectedPath.count > 2 {
                    selectedPath[2] = selectedItem
                } else {
                    selectedPath.append(selectedItem)
                }
            }
        }
        
        // 更新Tab状态
        updateTabStates()
    }
}
