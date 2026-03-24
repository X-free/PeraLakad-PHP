//
//  HomeModel.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/23.
//


import UIKit

class HomeModel: BaseModel {
    var higher: Higher?
    var swordsmanship: Swordsmanship?
    var extracts: Extracts?
    var letting: Int?
    var bestow: Int?
    var freak: String?
    var creator: String?
    var daoists: String?
    var privilege: Privilege?
    var gains: Gains?
}

class Higher: BaseModel {
    var foundation: String?
    var haha: [HigherHaha]?
}

class HigherHaha: BaseModel {
    var revealing: Int?
    var vibrated: String?
    var tablet: String?
    var recognizing: String?
    var roared: String?
    var lips: String?
    var shall: String?
    var according: String?
    var wielding: String?
    var slaying: String?
    var fullest: String?
}

class Swordsmanship: BaseModel {
    var foundation: String?
    var haha: [SwordsmanshipHaha]?
}

class SwordsmanshipHaha: BaseModel {
    var lan: String?
    var accurate: String?
}

class Extracts: BaseModel {
    var foundation: String?
    var haha: [ExtractsHaha]?
}

class ExtractsHaha: BaseModel {
    var revealing: Int?
    var vibrated: String?
    var tablet: String?
    var recognizing: String?
    var basic: String?
    var lips: String?
    var sheathing: String?
    var fullest: String?
    var consists: String?
    var essence: String?
    var roared: String?
    var emotions: String?
    var dignity: String?
    var maintain: String?
    var apprentice: String?
    var flushed: String?
    var accurate: String?
    var shall: String?
    var brightened: String?
    var relationship: String?
    var slaying: String?
    var enhance: String?
    var string: String?
}

class Privilege: BaseModel {
    var gain: String?
    var roll: String?
}

class Gains: BaseModel {
    var foundation: String?
    var haha: [GainsHaha]?
}

class GainsHaha: BaseModel {
    var accurate: String?
    var admiringly: String?
}
