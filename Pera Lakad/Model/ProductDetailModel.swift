//
//  ProductDetailModel.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/24.
//


import UIKit

class ProductDetailModel: BaseModel {
    var spewed: Int?
    var accurate: String?
    var initially: ProductInitiallyModel?
    var supreme: [ProductSupremeModel]?
    var core: ProductCoreModel?
}

class ProductInitiallyModel: BaseModel {
    var revealing: String?
    var vibrated: String?
    var brightly: String?
    var sword: Int?
    var descendant: String?
    var summoned: String?
    var transported: String?
    var recorded: String?
    var sheathing: String?
    var techniques: String?
}

class ProductSupremeModel: BaseModel {
    var injected: String?
    var characters: String?
    var foundation: Int?
    var accurate: String?
    var ordinary: Int?
    var sophisticated: String?
    var hymns: String?
    var peculiar: Int?
    var stele: Int?
    var dao: Int?
    var surpassed: String?
    var realm: String?
}

class ProductCoreModel: BaseModel {
    var hymns: String?
    var accurate: String?
    var foundation: Int?
    var injected: String?
}
