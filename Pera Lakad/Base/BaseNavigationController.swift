import UIKit

class BaseNavigationController: UINavigationController {
    
    var statusBarView: UIView?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // 禁用系统右滑返回手势
        interactivePopGestureRecognizer?.isEnabled = false
        navigationBar.isTranslucent = true
        navigationBar.isHidden = true
    }
    
    override func pushViewController(_ viewController: UIViewController, animated: Bool) {
        if children.count == 1 {
            viewController.hidesBottomBarWhenPushed = true
        }
        super.pushViewController(viewController, animated: animated)
    }
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
        return topViewController?.preferredStatusBarStyle ?? .default
    }
}
