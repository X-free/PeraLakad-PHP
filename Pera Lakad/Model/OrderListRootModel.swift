//
//  OrderListRootModel.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/24.
//


import UIKit
class OrderListRootModel: BaseModel {
    var palms: [OrderPalmsModel]?
    var properly: Int?
}
class OrderPalmsModel: BaseModel {
    var sword: String?
    var behaviour: OrderBehaviourModel?
}
class OrderBehaviourModel: BaseModel {
    var sword: Int?
    var abnormal: Int?
    var tablet: String?
    var vibrated: String?
    var gluttonous: String?
    var annoyance: String?
    var shock: String?
    var surging: String?
    var taking: String?
    var subconsciously: String?
    var escape: String?
    var eagle: String?
    var spoken: String?
    var worthy: String?
    var detect: Int?
    var zhu: String?
}
