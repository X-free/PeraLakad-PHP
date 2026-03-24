//
//  WebViewController.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/24.
//

import UIKit
import MessageUI
import StoreKit
@preconcurrency import WebKit

class WebViewController: BaseViewController {
    
    var url: String!
    
    // MARK: - Properties
    private var webView = WKWebView()
    private let progressView = UIProgressView(progressViewStyle: .default)
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        loadWebContent()
    }
    
    override func backBtnClick() {
        if webView.canGoBack {
            webView.goBack()
        } else {
//            super.backBtnClick()
            if self.navigationController != nil {
                navigationController?.popToRootViewController(animated: true)
            }else {
                self.dismiss(animated: true)
            }
        }
    }
    
    // MARK: - UI Setup
    private func setupUI() {
        scrollView.isHidden = true
        tapGesture?.isEnabled = false
        
        // 配置WKWebView
        let configuration = WKWebViewConfiguration()
        
        // 添加JS交互脚本
        let userContentController = WKUserContentController()
        userContentController.add(self, name: "turtleRad")
        userContentController.add(self, name: "figOnionP")
        userContentController.add(self, name: "watermelo")
        userContentController.add(self, name: "garlicCho")
        userContentController.add(self, name: "broccoliM")
        userContentController.add(self, name: "butterfly")
        configuration.userContentController = userContentController
        
        webView = WKWebView(frame: .zero, configuration: configuration)
        webView.translatesAutoresizingMaskIntoConstraints = false
        webView.backgroundColor = .white
        
        // 设置代理
        webView.uiDelegate = self
        webView.navigationDelegate = self
        
        // 监听进度
        webView.addObserver(self, forKeyPath: "estimatedProgress", options: .new, context: nil)
        // 监听标题变化
        webView.addObserver(self, forKeyPath: "title", options: .new, context: nil)
        
        view.addSubview(webView)
        webView.snp.makeConstraints { make in
            make.left.right.bottom.equalToSuperview()
            make.top.equalTo(navView.snp.bottom)
        }
        
        // 进度条设置
        progressView.progressTintColor = .primary
        view.addSubview(progressView)
        
        progressView.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
            make.top.equalTo(navView.snp.bottom)
        }
        
        view.insertSubview(webView, belowSubview: progressView)
    }
    
    // MARK: - Load Content
    private func loadWebContent() {
//        url = "https://pt-limjoco-construction.com/test"
        let request = URLRequest(url: URL(string: url)!)
        webView.load(request)
    }
    
    // MARK: - KVO
    override func observeValue(forKeyPath keyPath: String?, of object: Any?, change: [NSKeyValueChangeKey : Any]?, context: UnsafeMutableRawPointer?) {
        if keyPath == "estimatedProgress" {
            progressView.progress = Float(webView.estimatedProgress)
            // 加载完成后隐藏进度条
            if webView.estimatedProgress >= 1.0 {
                UIView.animate(withDuration: 0.3) {
                    self.progressView.alpha = 1
                } completion: { _ in
                    self.progressView.progress = 0
                    self.progressView.alpha = 0
                }
            } else {
                self.progressView.alpha = 1
            }
        } else if keyPath == "title" {
            // 同步网页标题到导航栏
            title = webView.title
        } else {
            super.observeValue(forKeyPath: keyPath, of: object, change: change, context: context)
        }
    }
    
    // MARK: - Deinitialization
    deinit {
        webView.removeObserver(self, forKeyPath: "estimatedProgress")
        webView.removeObserver(self, forKeyPath: "title")
        webView.configuration.userContentController.removeScriptMessageHandler(forName: "turtleRad")
        webView.configuration.userContentController.removeScriptMessageHandler(forName: "figOnionP")
        webView.configuration.userContentController.removeScriptMessageHandler(forName: "watermelo")
        webView.configuration.userContentController.removeScriptMessageHandler(forName: "garlicCho")
        webView.configuration.userContentController.removeScriptMessageHandler(forName: "broccoliM")
        webView.configuration.userContentController.removeScriptMessageHandler(forName: "butterfly")
    }
}

// MARK: - WKNavigationDelegate
extension WebViewController: WKNavigationDelegate {
    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
        print("网页加载失败: \(error.localizedDescription)")
    }
}

// MARK: - WKUIDelegate
extension WebViewController: WKUIDelegate {
    // 处理网页的alert弹窗
    func webView(_ webView: WKWebView, runJavaScriptAlertPanelWithMessage message: String, initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping () -> Void) {
        let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "确定", style: .default, handler: { _ in
            completionHandler()
        }))
        present(alert, animated: true)
    }
}

// MARK: - WKScriptMessageHandler
extension WebViewController: WKScriptMessageHandler {
    // 处理JS调用原生的方法
    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        print("++++++++h5参数：\(message.body)")
        let method = message.name
        let dict = message.body
        
        switch method {
            // 上报埋点
        case "turtleRad":
            if let params = dict as? [String], params.count >= 2 {
                print("收到turtleRad的数组参数：\(params)")
                let productId = params[0]
                let orderNo = params[1]
                let time = "\(Date().timeIntervalSince1970)"
                ReportUtils.shared.reportPoint(productId: productId, type: "10", beginTime: time, endTime: time, orderId: orderNo)
            }
            break
            // 跳转原生或H5
        case "figOnionP":
            if let url = dict as? String {
                pushNativeOrH5(url: url)
            }
            break
            // 关闭当前H5页面
        case "watermelo":
            navigationController?.popViewController(animated: true)
            break
            // 回到首页
        case "garlicCho":
            navigationController?.popToRootViewController(animated: true)
            let app: AppDelegate = UIApplication.shared.delegate as! AppDelegate
            let tabbar = app.window?.rootViewController as? MainTabBarController
            tabbar?.selectedIndex = 0
            break
            // 发邮件
        case "broccoliM":
//            if let ppap = dict as? String {
//                sendEmail(email: ppap.replacingOccurrences(of: "email:", with: ""))
//            }
            DispatchQueue.main.async {
                if let scene = UIApplication.shared.connectedScenes.first(where: { $0.activationState == .foregroundActive }) as? UIWindowScene {
                    SKStoreReviewController.requestReview(in: scene)
                }
            }

            break
            // 弹出APP系统评分弹窗
        case "butterfly":
            SKStoreReviewController.requestReview()
            break
            
        default:
            print("未实现的方法: \(method)")
        }
    }
    
    func sendEmail(email: String) {
        let mobile = UserManager.shared.mobile
        let urlString = "mailto:\(email)?body=Billease-Account:\(mobile):".addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        let url = URL(string: urlString)
        if UIApplication.shared.canOpenURL(url!) {
            UIApplication.shared.open(url!, options: [:], completionHandler: nil)
        }
    }
    
    func getAppName() -> String? {
        if let displayName = Bundle.main.object(forInfoDictionaryKey: "CFBundleDisplayName") as? String {
            return displayName
        }
        return Bundle.main.object(forInfoDictionaryKey: "CFBundleName") as? String
    }
}
