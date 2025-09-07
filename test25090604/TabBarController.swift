//
//  TabBarController.swift
//  test25090604
//
//  Created by 黃庭璋 on 2025/9/6.
//

import UIKit

class TabBarController: UITabBarController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTabBar()
    }
    
    private func setupTabBar() {
        // 建立首頁 View Controller
        let homeVC = HomeViewController()
        let homeNavController = UINavigationController(rootViewController: homeVC)
        homeNavController.tabBarItem = UITabBarItem(title: "首頁", image: UIImage(systemName: "house"), tag: 0)
        
        // 建立標記 View Controller
        let badgeVC = BadgeViewController()
        let badgeNavController = UINavigationController(rootViewController: badgeVC)
        badgeNavController.tabBarItem = UITabBarItem(title: "標記", image: UIImage(systemName: "bell"), tag: 1)
        
        // 建立切換 View Controller
        let toggleVC = ToggleViewController()
        let toggleNavController = UINavigationController(rootViewController: toggleVC)
        toggleNavController.tabBarItem = UITabBarItem(title: "切換", image: UIImage(systemName: "switch.2"), tag: 2)
        
        // 設定 Tab Bar 的 View Controllers
        self.viewControllers = [homeNavController, badgeNavController, toggleNavController]
        
        // 設定預設選取第一個分頁
        self.selectedIndex = 0
        
        // 自訂 Tab Bar 樣式
        tabBar.tintColor = .systemBlue
        tabBar.unselectedItemTintColor = .systemGray
        tabBar.backgroundColor = .systemBackground
    }
}
