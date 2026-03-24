//
//  nav+pop.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/24.
//

import UIKit

extension UINavigationController {
    /// 弹出到指定类型的视图控制器
    /// - Parameters:
    ///   - vcType: 目标VC的类型（如：HomeViewController.self）
    ///   - animated: 是否需要动画
    func popToViewController(ofType vcType: UIViewController.Type, animated: Bool = true) {
        // 遍历导航栈中的所有VC
        for vc in viewControllers {
            // 找到目标类型的VC
            if vc.isKind(of: vcType) {
                popToViewController(vc, animated: animated)
                return
            }
        }
        popViewController(animated: animated)
    }
    
    /// 弹出到指定标题的视图控制器（适用于无法直接获取类型的场景）
    /// - Parameters:
    ///   - title: 目标VC的标题
    ///   - animated: 是否需要动画
    func popToViewController(withTitle title: String, animated: Bool = true) {
        for vc in viewControllers {
            if vc.title == title {
                popToViewController(vc, animated: animated)
                return
            }
        }
        popToRootViewController(animated: animated)
    }
    
    func pushAndKeepOnlyRoot(_ viewController: UIViewController, animated: Bool = true) {
        viewController.hidesBottomBarWhenPushed = true
        // 1. 确保导航栈有根VC
        guard let rootVC = viewControllers.first else {
            // 没有根VC时直接设置新VC为唯一页面
            setViewControllers([viewController], animated: animated)
            return
        }
        
        // 2. 构建新的导航栈：[根VC, 新VC]
        let newViewControllers = [rootVC, viewController]
        
        // 3. 更新导航栈
        setViewControllers(newViewControllers, animated: animated)
    }
}
