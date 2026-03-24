//
//  ContactRelationRootModel.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/26.
//


import UIKit

class ContactRelationRootModel: BaseModel {
    var attacked: ContactAttackedModel?
}

class ContactAttackedModel: BaseModel {
    var palms: [ContactPalmModel]?
    var figmain: String?
}

class ContactPalmModel: BaseModel {
    var spiritual: String?
    var absolutely: String?
    var gathered: String?
    var brandished: String?
    var attacking: String?
    var joined: String?
    var remaining: String?
    var unconsciously: String?
    var slowed: String?
    var quickened: [FormOption]?
}

