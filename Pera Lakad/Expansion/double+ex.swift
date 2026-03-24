//
//  double+ex.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/14.
//

import UIKit

// 屏幕适配扩展
extension Double {
    /// 自适应宽度，基于375pt设计稿
    var w: CGFloat {
        let screenWidth = UIScreen.main.bounds.width
        return CGFloat(self) * (screenWidth / 375.0)
    }
    
    /// 自适应高度，基于667pt设计稿
    var h: CGFloat {
        let screenHeight = UIScreen.main.bounds.height
        return CGFloat(self) * (screenHeight / 667.0)
    }
    
    /// 字体
    var s: CGFloat {
        let screenWidth = UIScreen.main.bounds.width
        return CGFloat(self) * (min(screenWidth / 375.0, 1.3))
    }
}

// 为CGFloat添加相同的扩展
extension CGFloat {
    var w: CGFloat {
        Double(self).w
    }
    
    var h: CGFloat {
        Double(self).h
    }
    
    var s: CGFloat {
        Double(self).s
    }
}

