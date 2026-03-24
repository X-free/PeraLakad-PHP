//
//  QuestionsViewController.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/16.
//

import UIKit

class QuestionsViewController: BaseViewController {
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Common Question"
        navView.backgroundColor = .white
        view.backgroundColor = .white
        
        let image = UIImageView()
        image.image = UIImage(named: "bg_questions")
        image.contentMode = .scaleAspectFit
        contentView.addSubview(image)
        image.snp.makeConstraints { make in
            make.width.equalTo(345.w)
            make.height.equalTo(586.w)
            make.centerX.equalToSuperview()
            make.top.equalTo(10.w)
            make.bottom.lessThanOrEqualTo(0)
        }
    }

}
