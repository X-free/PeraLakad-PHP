//
//  BaseModel.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/18.
//


import Foundation
import HandyJSON

// MARK: - 支持嵌套模型的基础类
class BaseModel: HandyJSON, Decodable {
    // 实现HandyJSON的空初始化方法
    required init() {}
}
