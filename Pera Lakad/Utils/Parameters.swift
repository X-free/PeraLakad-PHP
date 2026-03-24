////
////  Parameters.swift
////  Pera Lakad
////
////  Created by ice on 2025/8/23.
////
//
//
//// 定义符合协议的参数结构
//struct Parameters: EnBaseModel, Sendable {
//    let data: [String: AnyEnBaseModel]?
//    
//    // 初始化方法：从[String: Any]?转换
//    init(dictionary: [String: Any]?) {
//        guard let dict = dictionary else {
//            self.data = nil
//            return
//        }
//        
//        // 将[String: Any]转换为[String: AnyEnBaseModel]
//        self.data = dict.reduce(into: [:]) { result, item in
//            result[item.key] = AnyEnBaseModel(item.value)
//        }
//    }
//    
//    // 实现EnBaseModel协议
//    func encode(to encoder: Encoder) throws {
//        var container = encoder.container(keyedBy: CodingKeys.self)
//        try container.encode(data, forKey: .data)
//    }
//    
//    enum CodingKeys: String, CodingKey {
//        case data
//    }
//}
//
//// 辅助类型：包装任意可编码值
//struct AnyEnBaseModel: EnBaseModel, Sendable {
//    private let value: Any
//    
//    init(_ value: Any) {
//        self.value = value
//    }
//    
//    // 处理各种类型的编码
//    func encode(to encoder: Encoder) throws {
//        if let intValue = value as? Int {
//            try intValue.encode(to: encoder)
//        } else if let stringValue = value as? String {
//            try stringValue.encode(to: encoder)
//        } else if let boolValue = value as? Bool {
//            try boolValue.encode(to: encoder)
//        } else if let doubleValue = value as? Double {
//            try doubleValue.encode(to: encoder)
//        } else if let arrayValue = value as? [Any] {
//            var container = encoder.unkeyedContainer()
//            for item in arrayValue {
//                try container.encode(AnyEnBaseModel(item))
//            }
//        } else if let dictValue = value as? [String: Any] {
//            var container = encoder.container(keyedBy: DynamicCodingKey.self)
//            for (key, value) in dictValue {
//                try container.encode(AnyEnBaseModel(value), forKey: DynamicCodingKey(key: key))
//            }
//        } else {
//            throw EncodingError.invalidValue(
//                value,
//                EncodingError.Context(
//                    codingPath: encoder.codingPath,
//                    debugDescription: "不支持的类型: \(type(of: value))"
//                )
//            )
//        }
//    }
//}
//
//// 动态编码键
//struct DynamicCodingKey: CodingKey, Sendable {
//    let key: String
//    
//    init(key: String) {
//        self.key = key
//    }
//    
//    var stringValue: String { key }
//    var intValue: Int? { nil }
//    
//    init?(stringValue: String) {
//        self.key = stringValue
//    }
//    
//    init?(intValue: Int) {
//        return nil
//    }
//}
