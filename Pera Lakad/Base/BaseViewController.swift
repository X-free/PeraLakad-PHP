import UIKit
import SnapKit

// 返回按钮样式枚举
enum BackButtonStyle {
    case white
    case black
}

class BaseViewController: UIViewController {
    // 标题
    override var title: String? {
        didSet {
            self.titleLab.text = title
        }
    }
    
    var isDarkStatusBar: Bool = true {
        didSet {
            updateStatusBarStyle()
        }
    }
    
    // 返回按钮样式
    var backButtonStyle: BackButtonStyle = .black {
        didSet {
            backBtn.setImage(UIImage(named: backButtonStyle == .white ? "nav_back_white" : "nav_back_black"), for: .normal)
        }
    }
    
    // 模态跳转时是否使用全屏样式
    var modalPresentationIsFullscreen: Bool = true
    
    // 1. 设置状态栏文字颜色（白色适合深色背景，黑色适合浅色背景）
    override var preferredStatusBarStyle: UIStatusBarStyle {
        return isDarkStatusBar ? .darkContent : .lightContent
    }
    
    // 2. 可选：如果需要动态修改状态栏颜色，调用此方法刷新
    func updateStatusBarStyle() {
        setNeedsStatusBarAppearanceUpdate()
    }
    
    var navView: UIView!
    
    var titleLab: UILabel!
    
    var backBtn: UIButton!
    
    var scrollView: UIScrollView!
    
    var contentView: UIView!
    
    var refreshControl: UIRefreshControl?
    
    // 点击收起键盘
    var tapGesture: UITapGestureRecognizer?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupBaseView()
//        setupTapGesture()
        setupModalPresentationStyle()
    }
    
    private func setupBaseView() {
        view.backgroundColor = .bgColor
        navView = UIView()
        view.addSubview(navView)
        navView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(ScreenUtils.navTotalHeight)
        }
        
        backBtn = UIButton(type: .custom)
        backBtn.setImage(UIImage(named: "nav_back_black"), for: .normal)
        backBtn.addTarget(self, action: #selector(backBtnClick), for: .touchUpInside)
        navView.addSubview(backBtn)
        backBtn.snp.makeConstraints { make in
            make.left.equalTo(7.w)
            make.bottom.equalToSuperview()
            make.width.height.equalTo(ScreenUtils.navHeight)
        }
        
        titleLab = UILabel()
        titleLab.text = title
        titleLab.textColor = .black
        titleLab.font = UIFont.systemFont(ofSize: 15.s, weight: .medium)
        titleLab.textAlignment = .center
        navView.addSubview(titleLab)
        titleLab.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalToSuperview()
            make.height.equalTo(ScreenUtils.navHeight)
            make.width.lessThanOrEqualTo(250.w)
        }
        
        scrollView = UIScrollView()
        scrollView.contentInsetAdjustmentBehavior = .never
        scrollView.showsVerticalScrollIndicator = false
        view.addSubview(scrollView)
        scrollView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.top.equalTo(navView.snp.bottom)
        }
        
        contentView = UIView()
        scrollView.addSubview(contentView)
        contentView.snp.makeConstraints { make in
            make.edges.equalTo(scrollView)
            make.width.equalTo(scrollView)
            make.height.greaterThanOrEqualTo(ScreenUtils.screenHeight - ScreenUtils.navTotalHeight)
        }
    }
    
    func setupRefreshControl() {
        refreshControl = UIRefreshControl()
        refreshControl?.tintColor = .mainText
        refreshControl?.attributedTitle = NSAttributedString(string: "loading...") //
        refreshControl?.addTarget(self, action: #selector(refreshData), for: .valueChanged)
        scrollView.refreshControl = refreshControl
    }
    
    @objc func refreshData() {
        print("----开始刷新")
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            print("结束刷新")
            self.scrollView.refreshControl?.endRefreshing()
        }
    }
    
    // 配置模态跳转样式为全屏
    private func setupModalPresentationStyle() {
        if modalPresentationIsFullscreen {
            modalPresentationStyle = .fullScreen
        }
    }
    
    // 设置点击空白处收起键盘的手势
//    private func setupTapGesture() {
//        tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
//        tapGesture?.cancelsTouchesInView = false
//        view.addGestureRecognizer(tapGesture!)
//    }

    // 收起键盘
//    @objc private func dismissKeyboard() {
//        view.endEditing(true)
//    }

    // 返回按钮点击事件 - 子类可以重写此方法
    @objc open func backBtnClick() {
        if let nav = navigationController {
            if nav.viewControllers.count > 1 {
                nav.popViewController(animated: true)
            } else {
                dismiss(animated: true, completion: nil)
            }
        } else {
            dismiss(animated: true, completion: nil)
        }
    }
    
    // 模态推出视图控制器（默认带动画）
    override func present(_ viewControllerToPresent: UIViewController, animated: Bool = true, completion: (() -> Void)? = nil) {
        viewControllerToPresent.modalPresentationStyle = .fullScreen
        super.present(viewControllerToPresent, animated: animated, completion: completion)
    }
}

// 辅助扩展：通过颜色创建图片
extension UIImage {
    convenience init?(color: UIColor, size: CGSize = CGSize(width: 1, height: 1)) {
        let rect = CGRect(origin: .zero, size: size)
        UIGraphicsBeginImageContextWithOptions(rect.size, false, 0.0)
        color.setFill()
        UIRectFill(rect)
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        guard let cgImage = image?.cgImage else { return nil }
        self.init(cgImage: cgImage)
    }
}
