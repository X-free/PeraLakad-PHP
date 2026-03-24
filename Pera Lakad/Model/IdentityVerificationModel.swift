//
//  IdentityVerificationModel.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/24.
//


import UIKit

class IdentityVerificationModel: BaseModel {
    var create: IdentityCreateModel?
    var throne: Int?
    var accurate: String?
    var emperor: [[String]]?
    var foundation: Int?
}

class IdentityCreateModel: BaseModel {
    var ordinary: Int?
    var accurate: String?
    var firmament: String?
    var prodigies: IdentityProdigiesModel?
}

class IdentityProdigiesModel: BaseModel {
    var absolutely: String?
    var sect: String?
    var belongs: String?
}
