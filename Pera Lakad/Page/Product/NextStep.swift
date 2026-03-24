//
//  NextStep.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/24.
//

import Foundation

class NextStep {
    static let shared = NextStep()
    
    var model: ProductDetailModel?
    
    var id: String = ""
    
    func next(id: String) {
        self.id = id
        NetworkManager.shared.post(path: "/ppl/stick", parameters: [
            "ruyan": id,
            "slash": confusionString,
            "marked": confusionString
        ]) { (result: ZBHttpResult<ProductDetailModel>?, error: Error?) in
            if let result = result, result.yu == "0" {
                if result.concerned?.spewed != 200 {
                    let vc = WebViewController()
                    vc.url = encoding(url: addCommomParams(result.concerned?.accurate ?? ""))
                    getTopVC()?.navigationController?.pushAndKeepOnlyRoot(vc)
                } else {
                    self.model = result.concerned
                    self.nextStep()
                }
            }
        }
    }
    
    // 下一步 认证
    private func nextStep() {
        if let hymns = self.model?.core?.hymns, !hymns.isEmpty {
            jumpVCByType(hymns: hymns)
        } else { // 全部完成
            getOrderUrl()
        }
    }
    
    private func jumpVCByType(hymns: String) {
        if hymns == "goworkf" {
            self.getPublickData()
        } else if hymns == "goworkg" {
            let vc = InfoViewController()
            vc.id = self.id
            getTopVC()?.navigationController?.pushViewController(vc, animated: true)
        } else if hymns == "goworkh" {
            let vc = WorkViewController()
            vc.id = self.id
            getTopVC()?.navigationController?.pushViewController(vc, animated: true)
        } else if hymns == "goworki" {
            let vc = ContactViewController()
            vc.id = self.id
            getTopVC()?.navigationController?.pushViewController(vc, animated: true)
        } else if hymns == "goworkj" {
            let vc = BankViewController()
            vc.id = self.id
            getTopVC()?.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    private func getPublickData() { // 人脸认证信息
        NetworkManager.shared.get(path: "/ppl/immigrant", parameters: [
            "ruyan": id,
            "technique": confusionString
        ]) { (result: ZBHttpResult<IdentityVerificationModel>?, error: Error?) in
            if let result = result, result.yu == "0" {
                if result.concerned?.create?.ordinary == 0 {
                    let vc = AuthMethodVC()
                    vc.id = self.id
                    vc.model = result.concerned
                    getTopVC()?.navigationController?.pushViewController(vc, animated: true)
                } else if result.concerned?.create?.ordinary == 1, result.concerned?.throne == 0 {
                    let vc = AuthIDCardVC()
                    vc.id = self.id
                    vc.type = result.concerned?.create?.firmament ?? ""
                    getTopVC()?.navigationController?.pushViewController(vc, animated: true)
                } else if result.concerned?.create?.ordinary == 1, result.concerned?.throne == 1 {
                    let vc = AuthIDResultVC()
                    vc.id = self.id
                    getTopVC()?.navigationController?.pushViewController(vc, animated: true)
                }
            }
        }
    }
    
    private func getOrderUrl() {
        NetworkManager.shared.post(path: "/ppl/teaching", parameters: [
            "damn": self.model?.initially?.brightly ?? "",
            "sensed": confusionString,
            "mood": confusionString,
            "realisation": confusionString,
            "actions": confusionString,
        ]) { (result: ZBHttpResult<ProductDetailModel>?, error: Error?) in
            if let result = result, result.yu == "0" {
                let time = "\(Date().timeIntervalSince1970)"
                ReportUtils.shared.reportPoint(productId: self.id, type: "9", beginTime: time, endTime: time)
                let vc = WebViewController()
                vc.url = encoding(url: addCommomParams(result.concerned?.accurate ?? ""))
                getTopVC()?.navigationController?.pushAndKeepOnlyRoot(vc)
            }
        }
    }
    
}
