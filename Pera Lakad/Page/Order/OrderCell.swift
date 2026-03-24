//
//  OrderCell.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/17.
//
import UIKit
import Kingfisher

class OrderCell: UITableViewCell {
    
    ///类型 1逾期 2还款中 3未申请 4审核中 5已完成
    let statusImg = UIImageView()
    let statusLab = UILabel()
    
    let item = UIView()
    let stackView = UIStackView()

    let topView = UIView()
    let iconImg = UIImageView()
    let nameView = GradientView()
    let nameLab = UILabel()
    let moneyKeyLab = UILabel()
    let moneyLab = UILabel()
    
    let dateView = UIView()
    let dateKeyLab = UILabel()
    let dateLab = UILabel()
    
    let noticeView = UIView()
    let noticeImg = UIImageView()
    let noticeLine = UIView()
    let noticeLab = UILabel()
    
    let applyView = UIView()
    let spaceView = UIView() // apply 不显示时 显示这个占位
    
    let applyBtn = GradientButton()
    
    var model: OrderPalmsModel? {
        didSet{
            let url = URL(string: model?.behaviour?.tablet ?? "")
            iconImg.kf.setImage(with: url)
            nameLab.text = model?.behaviour?.vibrated
            
            moneyKeyLab.text = model?.behaviour?.shock
            if let surging = model?.behaviour?.surging {
                moneyLab.text = surging.contains("₱") ? surging : "₱\(surging)"
            }
            
            dateKeyLab.text = "\(model?.behaviour?.taking ?? ""):"
            dateLab.text = model?.behaviour?.subconsciously
            
            if isEmptyStr(model?.behaviour?.worthy) {
                noticeView.isHidden = true
            } else {
                noticeView.isHidden = false
                noticeLab.text = model?.behaviour?.worthy
            }
            
            if isEmptyStr(model?.behaviour?.spoken) {
                applyBtn.isHidden = true
            } else {
                applyBtn.isHidden = false
                applyBtn.setTitle(model?.behaviour?.spoken, for: .normal)
            }
            applyView.isHidden = applyBtn.isHidden
            spaceView.isHidden = !applyBtn.isHidden
            
//            "detect": 1,  //类型 1逾期 2还款中 3未申请 4审核中 5已完成  此字段用户判断背景色等
            if let detect = model?.behaviour?.detect {
                statusImg.image = UIImage(named: "ic_status\(detect)")
            }
            statusLab.text = model?.behaviour?.annoyance
        }
    }
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        backgroundColor = .clear
        setupUI()
    }
    
    func setupUI() {
        item.layer.cornerRadius = 20.w
        item.layer.masksToBounds = true
        item.layer.borderColor = UIColor.white.cgColor
        item.layer.borderWidth = 2
        item.backgroundColor = UIColor(hexString: "#DFEBFF")
        contentView.addSubview(item)
        item.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.top.equalTo(10.w)
            make.bottom.equalTo(-10.w)
        }
        
        stackView.axis = .vertical
        stackView.distribution = .fillProportionally
        stackView.alignment = .fill
        stackView.spacing = 10.w
        item.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        stackView.addArrangedSubview(topView)
        topView.snp.makeConstraints { make in
            make.top.equalToSuperview()
            make.left.right.equalToSuperview()
        }
        
        iconImg.layer.masksToBounds = true
        iconImg.layer.cornerRadius = 29.w
        iconImg.backgroundColor = .black
        topView.addSubview(iconImg)
        iconImg.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.top.equalTo(20.w)
            make.width.height.equalTo(58.w)
        }
        
        nameView.gradientColors = [
            UIColor(hexString: "#E49B00"),
            UIColor(hexString: "#DC5800")
        ]
        nameView.layer.cornerRadius = 6.w
        nameView.layer.masksToBounds = true
        topView.addSubview(nameView)
        nameView.snp.makeConstraints { make in
            make.centerX.equalTo(iconImg.snp.centerX)
            make.centerY.equalTo(iconImg.snp.bottom)
            make.height.equalTo(17.w)
            make.bottom.equalToSuperview()
        }
        
        nameLab.textColor = .white
        nameLab.font = .systemFont(ofSize: 10.s, weight: .medium)
        nameView.addSubview(nameLab)
        nameLab.snp.makeConstraints { make in
            make.left.equalTo(4.w)
            make.top.equalTo(2.w)
            make.bottom.equalTo(-2.w)
            make.right.equalTo(-4.w)
        }
        
        moneyKeyLab.font = .systemFont(ofSize: 12.s)
        topView.addSubview(moneyKeyLab)
        moneyKeyLab.snp.makeConstraints { make in
            make.left.equalTo(iconImg.snp.right).offset(10.w)
            make.top.equalTo(iconImg.snp.top)
            make.right.lessThanOrEqualTo(-10.w)
        }
        
        moneyLab.textColor = .primary
        moneyLab.font = .systemFont(ofSize: 54.s, weight: .bold)
        topView.addSubview(moneyLab)
        moneyLab.snp.makeConstraints { make in
            make.left.equalTo(iconImg.snp.right).offset(10.w)
            make.top.equalTo(moneyKeyLab.snp.bottom)
            make.right.lessThanOrEqualTo(-10.w)
        }
        
        dateView.backgroundColor = .white
        dateView.layer.masksToBounds = true
        dateView.layer.cornerRadius = 12.w
        dateView.layer.borderColor = UIColor.primary.cgColor
        dateView.layer.borderWidth = 2
        stackView.addArrangedSubview(dateView)
        dateView.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.height.equalTo(32.w)
        }
        
        dateKeyLab.font = .systemFont(ofSize: 12.s)
        dateView.addSubview(dateKeyLab)
        dateKeyLab.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.centerY.equalToSuperview()
        }
        
        dateLab.textAlignment = .right
        dateLab.font = .systemFont(ofSize: 12.s, weight: .bold)
        dateView.addSubview(dateLab)
        dateLab.snp.makeConstraints { make in
            make.right.equalTo(-15.w)
            make.centerY.equalToSuperview()
        }
        
        stackView.addArrangedSubview(noticeView)
        noticeView.snp.makeConstraints { make in
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
        }
        
        noticeImg.image = UIImage(named: "ic_order_notice")
        noticeView.addSubview(noticeImg)
        noticeImg.snp.makeConstraints { make in
            make.width.equalTo(24.w)
            make.height.equalTo(22.w)
            make.left.equalToSuperview()
            make.top.bottom.equalToSuperview()
        }
        
        noticeLine.backgroundColor = .black
        noticeView.addSubview(noticeLine)
        noticeLine.snp.makeConstraints { make in
            make.left.equalTo(noticeImg.snp.right).offset(6.w)
            make.width.equalTo(1)
            make.height.equalTo(20.w)
            make.centerY.equalToSuperview()
        }
        
        noticeLab.font = .systemFont(ofSize: 12.w)
        noticeView.addSubview(noticeLab)
        noticeLab.snp.makeConstraints { make in
            make.left.equalTo(noticeLine.snp.right).offset(6.w)
            make.centerY.equalToSuperview()
            make.right.lessThanOrEqualTo(-10.w)
        }
        
        stackView.addArrangedSubview(applyView)
        applyView.snp.makeConstraints { make in
            make.height.equalTo(40.w)
        }
        
        stackView.addArrangedSubview(spaceView)
        spaceView.snp.makeConstraints { make in
            make.height.equalTo(5.w)
        }
        
        applyBtn.setTitle("Repayment", for: .normal)
        applyBtn.setTitleColor(.white, for: .normal)
        applyBtn.titleLabel?.font = .systemFont(ofSize: 14.s, weight: .bold)
        applyBtn.isUserInteractionEnabled = false
        applyBtn.layer.masksToBounds = true
        applyBtn.layer.cornerRadius = 20.w
        applyBtn.gradientColors = [
            .gradientColor1,
            .gradientColor2
        ]
        contentView.addSubview(applyBtn)
        applyBtn.snp.makeConstraints { make in
            make.height.equalTo(40.w)
            make.bottom.equalTo(item.snp.bottom)
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
        }
        
        contentView.addSubview(statusImg)
        statusImg.snp.makeConstraints { make in
            make.width.equalTo(90.w)
            make.height.equalTo(31.5.w)
            make.top.equalTo(item.snp.top).offset(-4.w)
            make.right.equalTo(item.snp.right).offset(-15.w)
        }
        
        statusLab.textColor = .white
        statusLab.font = .systemFont(ofSize: 14.s, weight: .bold)
        statusImg.addSubview(statusLab)
        statusLab.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(5.w)
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
