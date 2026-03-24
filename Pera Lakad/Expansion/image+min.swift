//
//  image+min.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/24.
//

import UIKit

extension UIImage {
    /// 将图片压缩到 500KB 以内（约 512000 字节）
    func compressTo500KB () -> Data? {
        // 目标大小：500KB（1KB = 1024 字节）
        let targetMaxSize: Int = 500 * 1024
        // 初始压缩质量（0.8 平衡质量与大小，可调整）
        var compressionQuality: CGFloat = 0.8
        // 最小压缩质量（低于 0.1 后质量损失过大，停止继续压缩）
        let minCompressionQuality: CGFloat = 0.1
        // 1. 先尝试质量压缩（不改变尺寸，仅降低图片质量）
        guard var compressedData = self.jpegData (compressionQuality: compressionQuality) else {
            return nil
        }
        // 循环调整压缩质量，直到数据量 ≤ 500KB 或达到最小质量
        while compressedData.count > targetMaxSize && compressionQuality > minCompressionQuality {
            // 每次降低 0.1 的压缩质量
            compressionQuality -= 0.1
            // 重新压缩
            if let newData = self.jpegData (compressionQuality: compressionQuality) {
                compressedData = newData
            } else {
                break
            }
        }
        // 2. 若质量压缩到最小仍超过 500KB，进行尺寸压缩（按比例缩小图片尺寸）
        if compressedData.count > targetMaxSize {
            // 计算目标尺寸（按原图片宽高比缩小，确保不拉伸）
            let targetSize = calculateTargetSize (originalSize: self.size, maxDataSize: targetMaxSize)
            // 绘制缩小后的图片
            UIGraphicsBeginImageContextWithOptions (targetSize, false, UIScreen.main.scale)
            defer { UIGraphicsEndImageContext () }
            self.draw (in: CGRect (origin: .zero, size: targetSize))
            // 获取缩小后的图片
            guard let resizedImage = UIGraphicsGetImageFromCurrentImageContext () else {
                return compressedData // 尺寸压缩失败，返回之前质量压缩的结果
            }
            // 用 0.8 质量重新压缩缩小后的图片
            compressedData = resizedImage.jpegData (compressionQuality: 0.8) ?? compressedData
        }
        // 最终返回 ≤ 500KB 的图片数据（若仍超则返回当前最小数据）
        return compressedData
    }
    /// 辅助方法：根据目标数据大小计算图片的目标尺寸（按原比例）
    private func calculateTargetSize (originalSize: CGSize, maxDataSize: Int) -> CGSize {
        // 假设图片压缩质量 0.8 时，数据量与像素面积（宽 × 高）近似成正比
        // 先估算原图片按 0.8 质量压缩后的像素面积对应的理论数据量
        let originalPixelArea = originalSize.width * originalSize.height
        guard let originalData = self.jpegData (compressionQuality: 0.8), !originalData.isEmpty else {
            return originalSize
        }
        // 计算像素面积缩放比例（目标数据量 / 原数据量）
        let scaleRatio = CGFloat (maxDataSize) / CGFloat (originalData.count)
        // 计算目标像素面积（避免为 0，最小为原面积的 10%）
        let targetPixelArea = max (originalPixelArea * scaleRatio, originalPixelArea * 0.1)
        // 按原宽高比计算目标尺寸
        let widthRatio = sqrt (targetPixelArea / originalPixelArea)
        return CGSize (
            width: originalSize.width * widthRatio,
            height: originalSize.height * widthRatio
        )
    }
}
