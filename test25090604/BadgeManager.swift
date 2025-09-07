//
//  BadgeManager.swift
//  test25090604
//
//  Created by 黃庭璋 on 2025/9/6.
//

import UIKit

class BadgeManager {
    static let shared = BadgeManager()
    
    private init() {}
    
    private var _badgeCount: Int = 0
    
    var badgeCount: Int {
        get { return _badgeCount }
        set {
            _badgeCount = max(0, newValue) // 確保計數不會小於0
            updateAllBadges()
        }
    }
    
    func incrementBadge() {
        badgeCount += 1
    }
    
    func clearBadge() {
        badgeCount = 0
    }
    
    private func updateAllBadges() {
        // 找到 Tab Bar Controller 並更新 Badge
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first,
           let tabBarController = window.rootViewController as? UITabBarController {
            
            // 更新標記分頁的 Badge
            for (index, viewController) in tabBarController.viewControllers?.enumerated() ?? [].enumerated() {
                if let navController = viewController as? UINavigationController,
                   navController.topViewController is BadgeViewController {
                    if badgeCount > 0 {
                        tabBarController.tabBar.items?[index].badgeValue = "\(badgeCount)"
                    } else {
                        tabBarController.tabBar.items?[index].badgeValue = nil
                    }
                    break
                }
            }
        }
    }
}
