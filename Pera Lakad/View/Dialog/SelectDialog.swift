//
//  SelectDialog.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/20.
//

import UIKit
import SnapKit

typealias SelectedBlock = (FormOption) -> ()

class SelectDialog : UIView {
    let mainView = UIView()
    let bgView = UIView()
    
    let titleImg = UIImageView()
    let titleLab = UILabel()
    
    let scrollView = UIScrollView()
    let contentView = UIView()
    let stackView = UIStackView()
    
    var scrollHeightCons: Constraint?
    
    let confirmBtn = UIButton()
    let closeBtn = UIButton()
    
    var closeTap: TapBlock?
    var confirmTap: SelectedBlock?
    
    var selectImgs: [UIImageView] = []
    var selectIndex = 0 {
        didSet {
            refreshSelectView()
        }
    }
    
    var dataList: [FormOption]! {
        didSet {
            selectImgs.removeAll()
            stackView.arrangedSubviews.forEach { view in
                stackView.removeArrangedSubview(view)
            }
            for i in 0..<dataList.count {
                let item = buildItem(index: i)
                stackView.addArrangedSubview(item)
                item.snp.makeConstraints { make in
                    make.left.right.equalToSuperview()
                }
            }
        }
    }
    
    static func show(title: String, dataList:[FormOption], closeTap: TapBlock?, confirmTap: SelectedBlock?) {
        guard let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow }) else { return }
        let dialog = SelectDialog()
        dialog.closeTap = closeTap
        dialog.confirmTap = confirmTap
        dialog.dataList = dataList
        dialog.titleLab.text = title
        window.addSubview(dialog)
        dialog.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
    
    func refreshSelectView() {
        for i in 0..<selectImgs.count {
            let img = selectImgs[i]
            img.image = UIImage(named: i == selectIndex ? "ic_sel_orange" : "ic_sel_nor")
        }
    }
    
    func buildItem(index: Int) -> UIView {
        let view = UIView()
        view.tag = index
        view.backgroundColor = UIColor(hexString: "#EEEEEE")
        view.layer.cornerRadius = 12.w
        view.layer.masksToBounds = true
        
        let item = dataList[index]
        let showImg = !isEmptyStr(item.hateful)
        if showImg {
            let img = UIImageView()
            img.kf.setImage(with: URL(string: item.hateful ?? ""))
            img.layer.cornerRadius = 20.w
            img.layer.masksToBounds = true
            view.addSubview(img)
            img.snp.makeConstraints { make in
                make.width.height.equalTo(40.w)
                make.left.equalTo(15.w)
                make.centerY.equalToSuperview()
            }
        }
        
        let iconImg = UIImageView()
        iconImg.image = UIImage(named: "ic_sel_nor")
        view.addSubview(iconImg)
        iconImg.snp.makeConstraints { make in
            make.right.equalTo(-15.w)
            make.height.width.equalTo(22.w)
            make.top.equalTo(14.w)
            make.bottom.equalTo(-14.w)
        }
        
        let lab = UILabel()
        lab.text = dataList[index].absolutely
        lab.numberOfLines = 0
        lab.font = .systemFont(ofSize: 14.s, weight: .medium)
        view.addSubview(lab)
        lab.snp.makeConstraints { make in
            make.left.equalTo(showImg ? 65.w : 15.w)
            make.centerY.equalToSuperview()
            make.right.lessThanOrEqualTo(iconImg.snp.left).offset(-10.w)
        }
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(selectChange(_:)))
        view.addGestureRecognizer(tap)
        selectImgs.append(iconImg)
        return view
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
        
        titleLab.text = "Selector"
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
        }
        
        scrollView.showsVerticalScrollIndicator = false
        bgView.addSubview(scrollView)
        scrollView.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
            make.top.equalTo(46.w)
            make.height.equalTo(230.w)
            make.bottom.equalTo(confirmBtn.snp.top).offset(-25.w)
        }
        
        scrollView.addSubview(contentView)
        contentView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            make.width.equalTo(325.w)
        }
        
        stackView.axis = .vertical
        stackView.distribution = .fillProportionally
        stackView.alignment = .fill
        stackView.spacing = 10.w
        contentView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.top.equalToSuperview()
            make.left.equalTo(15.w)
            make.right.equalTo(-15.w)
            make.bottom.equalToSuperview()
        }
    }
    
    @objc func selectChange(_ tap: UIGestureRecognizer) {
        selectIndex = tap.view?.tag ?? 0
    }
    
    @objc func closeBtnClick() {
        closeTap?()
        removeFromSuperview()
    }
    
    @objc func confirmBtnClick() {
        confirmTap?(self.dataList[self.selectIndex])
        removeFromSuperview()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
