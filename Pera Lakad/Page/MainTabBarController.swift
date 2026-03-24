import UIKit
import SnapKit

// 主标签栏控制器
class MainTabBarController: UITabBarController {
    
    // 定义选中和未选中的文字样式
    private let normalTextAttributes: [NSAttributedString.Key: Any]
    private let selectedTextAttributes: [NSAttributedString.Key: Any]
    
    let homeVC = HomeViewController()
    
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        // 初始化文字样式
        let normalColor = UIColor(hexString: "#999999")
        let selectedColor = UIColor(hexString: "#333333")
        let normalFont = UIFont.systemFont(ofSize: 10.w, weight: .regular)
        let selectedFont = UIFont.systemFont(ofSize: 10.w, weight: .bold)
        
        normalTextAttributes = [
            .foregroundColor: normalColor,
            .font: normalFont
        ]
        
        selectedTextAttributes = [
            .foregroundColor: selectedColor,
            .font: selectedFont
        ]
        
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTabBarItemAppearance()
        setupViewControllers()
    }
    
    // 配置TabBarItem的外观
    private func setupTabBarItemAppearance() {
        // 背景色
        tabBar.barTintColor = .white
        tabBar.backgroundColor = .white
        
        // 移除顶部横线
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .white
        appearance.shadowColor = .clear
        tabBar.standardAppearance = appearance
        if #available(iOS 15.0, *) {
            tabBar.scrollEdgeAppearance = appearance
        } else {
            // Fallback on earlier versions
        }
        
        let itemAppearance = UITabBarItemAppearance()
        
        itemAppearance.normal.titleTextAttributes = normalTextAttributes
        itemAppearance.selected.titleTextAttributes = selectedTextAttributes
        
        // 应用到所有布局样式
        appearance.stackedLayoutAppearance = itemAppearance
        appearance.inlineLayoutAppearance = itemAppearance
        appearance.compactInlineLayoutAppearance = itemAppearance
        
        // 应用配置
        tabBar.standardAppearance = appearance
        if #available(iOS 15.0, *) {
            tabBar.scrollEdgeAppearance = appearance
        } else {
            // Fallback on earlier versions
        }
    }
    
    // 设置三个标签页
    private func setupViewControllers() {
        // 首页
        let homeNav = BaseNavigationController(rootViewController: homeVC)
        let homeItem = createTabBarItem(
            title: "Home  ",
            normalImage: "tab_home_normal",
            selectedImage: "tab_home_selected"
        )
        homeNav.tabBarItem = homeItem
        
        // 订单
        let orderVC = OrderViewController()
        let orderNav = BaseNavigationController(rootViewController: orderVC)
        let orderItem = createTabBarItem(
            title: "Order",
            normalImage: "tab_order_normal",
            selectedImage: "tab_order_selected"
        )
        orderNav.tabBarItem = orderItem
        
        // 我的
        let mineVC = MineViewController()
        let mineNav = BaseNavigationController(rootViewController: mineVC)
        let mineItem = createTabBarItem(
            title: "Mine   ",
            normalImage: "tab_mine_normal",
            selectedImage: "tab_mine_selected"
        )
        mineNav.tabBarItem = mineItem
        
        // 设置视图控制器数组
        viewControllers = [homeNav, orderNav, mineNav]
        
        // 设置默认选中首页
        selectedIndex = 0
        
        // 监听标签页切换，确保样式正确更新
        delegate = self
    }
    
    // 创建TabBarItem
    private func createTabBarItem(title: String, normalImage: String, selectedImage: String) -> UITabBarItem {
        let normal = UIImage(named: normalImage)?.withRenderingMode(.alwaysOriginal)
        let selected = UIImage(named: selectedImage)?.withRenderingMode(.alwaysOriginal)
        
        let item = UITabBarItem(
            title: title,
            image: normal,
            selectedImage: selected
        )
        
        // 为每个item单独设置文字属性，确保生效
        item.setTitleTextAttributes(normalTextAttributes, for: .normal)
        item.setTitleTextAttributes(selectedTextAttributes, for: .selected)
        
        return item
    }
}

// 实现TabBarControllerDelegate，处理标签切换事件
extension MainTabBarController: UITabBarControllerDelegate {
    func tabBarController(_ tabBarController: UITabBarController, didSelect viewController: UIViewController) {
        // 选中时可以添加额外的动画或逻辑
        guard let index = viewControllers?.firstIndex(of: viewController) else { return }
        
        // 获取当前选中的tabBarItem并高亮显示
        if let item = tabBar.items?[index] {
            item.setTitleTextAttributes(selectedTextAttributes, for: .selected)
        }
    }
    
    func tabBarController(_ tabBarController: UITabBarController, shouldSelect viewController: UIViewController) -> Bool {
        print(self.selectedIndex)
        var index = self.selectedIndex
        if viewController.children.first.self is HomeViewController {
            index = 0
        } else if viewController.children.first.self is OrderViewController {
            index = 1
        } else {
            index = 2
        }
        LocationPermissionManager.shared.checkAndRequestLocationPermission { result in
            if !result && self.homeVC.model?.letting == 1 {
                self.showDialog()
            } else {
                self.selectedIndex = index
            }
        }
        return false
    }
    
    func showDialog() {
        let alert = UIAlertController(title: "Title", message: "Please enable the location permission", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { action in
            if let url = URL(string: UIApplication.openSettingsURLString) {
                if UIApplication.shared.canOpenURL(url) {
                    UIApplication.shared.open(url, options: [:], completionHandler: nil)
                }
            }
        }))
        present(alert, animated: true)
    }
}
