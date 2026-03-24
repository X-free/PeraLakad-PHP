//
//  InfoDialog 2.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/20.
//

import UIKit

typealias DateBlock = (String, String, String) -> ()

class DateDialog : UIView {
    
    let mainView = UIView()
    let bgView = UIView()
    
    let titleImg = UIImageView()
    let titleLab = UILabel()
    
    let contentView = UIView()
    
    let confirmBtn = UIButton()
    let closeBtn = UIButton()
    
    var closeTap: TapBlock?
    var confirmTap: DateBlock?
    
    lazy var selectDataPicker: UIDatePicker = {
        let pi = UIDatePicker()
        pi.datePickerMode = .date
        pi.preferredDatePickerStyle = .wheels
        pi.locale = Locale(identifier: "en_PH")
        
        return pi
    }()
    
    lazy var dateformatter: DateFormatter = {
        let form = DateFormatter()
        form.dateFormat = "dd-MM-yyyy"
        
        return form
    }()
    
    // 单个选择器（多列）
    private let datePicker = CustomCurvaturePicker()
    
    // 数据
    private var days = Array(1...31)
    private let months = [1,2,3,4,5,6,7,8,9,10,11,12]
    private let years: [Int] = {
        let currentYear = Calendar.current.component(.year, from: Date())
        return Array((currentYear - 50)...currentYear)
    }()
    
    // 当前选中值
    private var selectedDay = 0
    private var selectedMonth = 0 // 0-based
    private var selectedYear = Calendar.current.component(.year, from: Date())
    
    static func show(day: String, month: String, year: String, closeTap: TapBlock?, confirmTap: DateBlock?) {
        guard let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow }) else { return }
        let dialog = DateDialog()
        dialog.closeTap = closeTap
        dialog.confirmTap = confirmTap
        dialog.selectedMonth = dialog.months.firstIndex(of: Int(month) ?? 1) ?? 0
        dialog.selectedYear = dialog.years.firstIndex(of: Int(year) ?? 1990) ?? 0
        dialog.selectedDay = dialog.days.firstIndex(of: Int(day) ?? 1) ?? 0
        dialog.setInitialDate()
        
        let form = DateFormatter()
        form.dateFormat = "dd-MM-yyyy"
        
        dialog.selectDataPicker.date = form.date(from: day) ?? Date()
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
        
        titleLab.text = "Date selection"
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
        
        contentView.backgroundColor = UIColor(hexString: "#DEEBFF")
        contentView.layer.cornerRadius = 12.w
        contentView.layer.masksToBounds = true
        bgView.addSubview(contentView)
        contentView.snp.makeConstraints { make in
            make.width.equalTo(295.w)
            make.height.equalTo(275.w)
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
        
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .fill
        stackView.distribution = .fillEqually
        contentView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
            make.top.equalTo(15.w)
            make.height.equalTo(20.w)
        }
        
//        let titles = ["Day", "Month", "Year"]
        let titles = ["Month", "Day", "Year"]
        for i in 0..<titles.count {
            let lab = UILabel()
            lab.textAlignment = .center
            lab.font = .systemFont(ofSize: 14.s)
            lab.text = titles[i]
            stackView.addArrangedSubview(lab)
        }
        
        contentView.addSubview(selectDataPicker)
        selectDataPicker.snp.makeConstraints { make in
            make.left.right.bottom.equalToSuperview()
            make.top.equalTo(stackView.snp.bottom)
        }
        
        // 添加选择器
        datePicker.isHidden = true
        datePicker.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(datePicker)
        datePicker.snp.makeConstraints { make in
            make.left.right.bottom.equalToSuperview()
            make.top.equalTo(stackView.snp.bottom)
        }
        datePicker.dataSource = self
        datePicker.delegate = self
        
        // 设置中间选中线样式
//        datePicker.subviews.forEach {
//            if $0.frame.height <= 1 {
//                $0.backgroundColor = .systemGray3
//            }
//        }
//        DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) { [weak self] in
//            guard let self = self else { return }
//            print(datePicker.subviews)
//            datePicker.subviews[1].backgroundColor = .white
//            for subview in self.datePicker.subviews {
//                if subview.frame.height > 40.w && subview.frame.height < 50.w {
//                    subview.backgroundColor = .white
//                    datePicker.sendSubviewToBack(subview)
//                    break
//                }
//            }
//        }
    }

    @objc func closeBtnClick() {
        closeTap?()
        removeFromSuperview()
    }
    
    @objc func confirmBtnClick() {
//        let day = String(format: "%02d", days[selectedDay])
//        let month = String(format: "%02d", months[selectedMonth])
//        let year = String(format: "%02d", years[selectedYear])
//        confirmTap?(day, month, year)
        
        let form = DateFormatter()
        form.dateFormat = "dd-MM-yyyy"
        
        let str = form.string(from: selectDataPicker.date)
        confirmTap?(str, "", "")
        
        removeFromSuperview()
    }
    
    // 核心：根据当前年月动态生成天数数组
    private func updateDaysArray () {
        // 1. 创建当前年月的日期组件
        var components = DateComponents ()
        components.month = months[selectedMonth]
        components.year = years[selectedYear]
        // 2. 获取当月的天数范围
        let calendar = Calendar.current
        guard let range = calendar.range (of: .day, in: .month, for: calendar.date (from: components)!) else {
            days = Array (1...31) // 异常情况默认 31 天
            return
        }
        // 3. 生成新的天数数组
        days = Array (range.lowerBound...range.upperBound)
        // 4. 调整选中的日期（如果超过新的天数范围，自动选最后一天）
        if selectedDay >= days.count {
            selectedDay = days.count - 1
        }
        // 5. 刷新日期列
        datePicker.reloadComponent (0)
        // 保持选中位置（自动滚动到调整后的日期）
        datePicker.selectRow (selectedDay, inComponent: 0, animated: true)
    }
    
    // 设置初始日期
    private func setInitialDate() {
        updateDaysArray()
        // 滚动到当前日期
        datePicker.selectRow(selectedDay, inComponent: 0, animated: false)
        datePicker.selectRow(selectedMonth, inComponent: 1, animated: false)
        datePicker.selectRow(selectedYear, inComponent: 2, animated: false)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension DateDialog : UIPickerViewDataSource, UIPickerViewDelegate {
    // 3列：Day(0)、Month(1)、Year(2)
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 3
    }
    
    // 每列的行数
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        switch component {
        case 0: return days.count
        case 1: return months.count
        case 2: return years.count
        default: return 0
        }
    }
    
    // 每列的宽度
    func pickerView(_ pickerView: UIPickerView, widthForComponent component: Int) -> CGFloat {
        return pickerView.frame.width / 3
    }
    
    func pickerView(_ pickerView: UIPickerView, rowHeightForComponent component: Int) -> CGFloat {
        return 40.w
    }
    
    // 每行的标题
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        switch component {
        case 0: return "\(days[row])"
        case 1: return "\(months[row])"
        case 2: return "\(years[row])"
        default: return nil
        }
    }
    
    // 选中行的样式
    func pickerView(_ pickerView: UIPickerView, viewForRow row: Int, forComponent component: Int, reusing view: UIView?) -> UIView {
        let lab = (view as? UILabel) ?? UILabel()
        lab.text = self.pickerView(pickerView, titleForRow: row, forComponent: component)
        lab.font = .systemFont(ofSize: 14.s, weight: .medium)
        lab.textAlignment = .center
        return lab
    }
    
    // 选中行变化时
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        switch component {
        case 0:
            selectedDay = row
        case 1:
            selectedMonth = row
            updateDaysArray () // 月份变了，更新天数
        case 2:
            selectedYear = row
            updateDaysArray () // 年份变了，更新天数
        default: break
        }
    }
}


class CustomCurvaturePicker: UIPickerView {
    // 调整这个值改变曲率感（1.0为默认，值越大中间越突出）
    var curvatureFactor: CGFloat = 1.2
    
    override func layoutSubviews() {
        super.layoutSubviews()
        // 调整选中区域的缩放效果
        subviews.forEach { subview in
            // 找到中间的选中区域视图
            if subview.bounds.height < rowSize(forComponent: 0).height * 2 {
                subview.layer.cornerRadius = 8.w * curvatureFactor
                subview.clipsToBounds = true
                // 轻微缩放中间区域增强曲率感
                subview.transform = CGAffineTransform(scaleX: curvatureFactor, y: 1.05)
            }
        }
    }
}
