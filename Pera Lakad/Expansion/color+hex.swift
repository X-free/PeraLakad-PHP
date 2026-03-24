//
//  color+hex.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/14.
//

import UIKit

extension UIColor {
    /// 从十六进制字符串创建颜色
    /// - Parameters:
    ///   - hexString: 十六进制颜色字符串，支持格式: #RGB, #RGBA, #RRGGBB, #RRGGBBAA, RGB, RGBA, RRGGBB, RRGGBBAA
    ///   - alpha: 可选的透明度，默认为1.0
    convenience init(hexString: String, alpha: CGFloat = 1.0) {
        // 移除可能存在的#号
        var cleanedString = hexString.trimmingCharacters(in: .whitespacesAndNewlines)
        if cleanedString.hasPrefix("#") {
            cleanedString.removeFirst()
        }
        
        // 检查字符串长度是否合法
        let length = cleanedString.count
        guard length == 3 || length == 4 || length == 6 || length == 8 else {
            fatalError("无效的十六进制颜色字符串: \(hexString)")
        }
        
        // 转换为大写，统一处理
        let hex = cleanedString.uppercased()
        var rgbValue: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&rgbValue)
        
        // 根据长度解析RGB值
        let red: UInt64, green: UInt64, blue: UInt64
        let hexAlpha: UInt64
        
        switch length {
        case 3: // RGB
            red = (rgbValue >> 8) * 17
            green = ((rgbValue >> 4) & 0x0F) * 17
            blue = (rgbValue & 0x0F) * 17
            hexAlpha = 0xFF
        case 4: // RGBA
            red = (rgbValue >> 12) * 17
            green = ((rgbValue >> 8) & 0x0F) * 17
            blue = ((rgbValue >> 4) & 0x0F) * 17
            hexAlpha = (rgbValue & 0x0F) * 17
        case 6: // RRGGBB
            red = (rgbValue >> 16)
            green = (rgbValue >> 8) & 0xFF
            blue = rgbValue & 0xFF
            hexAlpha = 0xFF
        case 8: // RRGGBBAA
            red = (rgbValue >> 24)
            green = (rgbValue >> 16) & 0xFF
            blue = (rgbValue >> 8) & 0xFF
            hexAlpha = rgbValue & 0xFF
        default:
            fatalError("无效的十六进制颜色字符串长度: \(length)")
        }
        
        // 计算最终的RGBA值（0.0-1.0范围）
        let redValue = CGFloat(red) / 255.0
        let greenValue = CGFloat(green) / 255.0
        let blueValue = CGFloat(blue) / 255.0
        let alphaValue = alpha == 1.0 ? CGFloat(hexAlpha) / 255.0 : alpha
        
        self.init(red: redValue, green: greenValue, blue: blueValue, alpha: alphaValue)
    }
    
    // 常用颜色便捷访问
    /// #000000
    static var mainText: UIColor { return UIColor(hexString: "#000000") }
    ///  #666666
    static var secondaryText: UIColor { return UIColor(hexString: "#666666") }
    /// #999999
    static var lightText: UIColor { return UIColor(hexString: "#999999") }
    /// #EEEEEE
    static var separator: UIColor { return UIColor(hexString: "#EEEEEE") }
    /// #0061FA
    static var primary: UIColor { return UIColor(hexString: "#0061FA") }
    /// #EAEDF9
    static var bgColor: UIColor { return UIColor(hexString: "#EAEDF9") }
    /// #FEAC02
    static var gradientColor1: UIColor { return UIColor(hexString: "#FEAC02") }
    /// #FD5902
    static var gradientColor2: UIColor { return UIColor(hexString: "#FD5902") }
}
