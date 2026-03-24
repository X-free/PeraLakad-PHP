//
//  url+param.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/24.
//

import Foundation

extension URL {
    /// 从URL中提取所有参数，返回键值对字典
    var parameters: [String: String] {
        var params: [String: String] = [:]
        
        // 检查URL是否有查询字符串
        guard let query = self.query else { return params }
        
        // 按&分割参数
        let queryItems = query.components(separatedBy: "&")
        
        for item in queryItems {
            // 按=分割键和值
            let keyValue = item.components(separatedBy: "=")
            guard keyValue.count == 2 else { continue }
            
            // 解码URL编码的字符（如空格、特殊符号）
            let key = keyValue[0].removingPercentEncoding ?? keyValue[0]
            let value = keyValue[1].removingPercentEncoding ?? keyValue[1]
            
            params[key] = value
        }
        
        return params
    }
    
    /// 根据参数名从URL中获取对应的值
    /// - Parameter key: 参数名
    /// - Returns: 参数值（可能为nil）
    func parameter(forKey key: String) -> String? {
        return parameters[key]
    }
}
