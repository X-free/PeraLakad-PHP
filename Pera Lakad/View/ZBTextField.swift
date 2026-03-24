//
//  PaddingTextField.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/16.
//

import UIKit

class ZBTextField: UITextField {
    
    // 定义内边距属性
    var padding: UIEdgeInsets = UIEdgeInsets(top: 10.w, left: 15.w, bottom: 10.w, right: 15.w)
    
    // 正常状态下的文本区域
    override func textRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: padding)
    }
    
    // 编辑状态下的文本区域（与正常状态保持一致）
    override func editingRect(forBounds bounds: CGRect) -> CGRect {
        return textRect(forBounds: bounds)
    }
    
    // 占位文字的区域（与文本区域保持一致）
    override func placeholderRect(forBounds bounds: CGRect) -> CGRect {
        return textRect(forBounds: bounds)
    }
}
