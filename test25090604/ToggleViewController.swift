//
//  ToggleViewController.swift
//  test25090604
//
//  Created by 黃庭璋 on 2025/9/6.
//

import UIKit

class ToggleViewController: UIViewController {
    
    private var isBadgeTabVisible = true {
        didSet {
            updateBadgeTabVisibility()
        }
    }
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Tab Bar 切換控制"
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let statusLabel: UILabel = {
        let label = UILabel()
        label.text = "標記分頁目前狀態：顯示"
        label.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let toggleButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("隱藏標記分頁", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        button.backgroundColor = .systemOrange
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let instructionLabel: UILabel = {
        let label = UILabel()
        label.text = "點擊按鈕可以控制「標記」分頁的顯示和隱藏\n\n注意：當標記分頁被隱藏時，你將無法看到該分頁按鈕"
        label.font = UIFont.systemFont(ofSize: 14)
        label.textAlignment = .center
        label.textColor = .systemGray
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let restoreButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("還原所有分頁", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        button.backgroundColor = .systemGreen
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupNavigationBar()
        updateStatusLabel()
    }
    
    private func setupUI() {
        view.backgroundColor = .systemBackground
        
        view.addSubview(titleLabel)
        view.addSubview(statusLabel)
        view.addSubview(toggleButton)
        view.addSubview(instructionLabel)
        view.addSubview(restoreButton)
        
        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 50),
            
            statusLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            statusLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 40),
            
            toggleButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            toggleButton.topAnchor.constraint(equalTo: statusLabel.bottomAnchor, constant: 30),
            toggleButton.widthAnchor.constraint(equalToConstant: 200),
            toggleButton.heightAnchor.constraint(equalToConstant: 50),
            
            instructionLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            instructionLabel.topAnchor.constraint(equalTo: toggleButton.bottomAnchor, constant: 40),
            instructionLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            instructionLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            restoreButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            restoreButton.topAnchor.constraint(equalTo: instructionLabel.bottomAnchor, constant: 40),
            restoreButton.widthAnchor.constraint(equalToConstant: 150),
            restoreButton.heightAnchor.constraint(equalToConstant: 45)
        ])
        
        toggleButton.addTarget(self, action: #selector(toggleButtonTapped), for: .touchUpInside)
        restoreButton.addTarget(self, action: #selector(restoreButtonTapped), for: .touchUpInside)
    }
    
    private func setupNavigationBar() {
        title = "切換"
        navigationController?.navigationBar.prefersLargeTitles = true
    }
    
    @objc private func toggleButtonTapped() {
        isBadgeTabVisible.toggle()
        
        // 添加動畫效果
        UIView.animate(withDuration: 0.1, animations: {
            self.toggleButton.transform = CGAffineTransform(scaleX: 1.05, y: 1.05)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                self.toggleButton.transform = CGAffineTransform.identity
            }
        }
    }
    
    @objc private func restoreButtonTapped() {
        isBadgeTabVisible = true
        
        // 添加動畫效果
        UIView.animate(withDuration: 0.1, animations: {
            self.restoreButton.transform = CGAffineTransform(scaleX: 1.05, y: 1.05)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                self.restoreButton.transform = CGAffineTransform.identity
            }
        }
    }
    
    private func updateBadgeTabVisibility() {
        guard let tabBarController = self.tabBarController else { return }
        
        if isBadgeTabVisible {
            // 顯示標記分頁
            if tabBarController.viewControllers?.count == 2 {
                // 如果目前只有2個分頁，需要插入標記分頁
                let badgeVC = BadgeViewController()
                let badgeNavController = UINavigationController(rootViewController: badgeVC)
                badgeNavController.tabBarItem = UITabBarItem(title: "標記", image: UIImage(systemName: "bell"), tag: 1)
                
                var viewControllers = tabBarController.viewControllers ?? []
                viewControllers.insert(badgeNavController, at: 1)
                tabBarController.setViewControllers(viewControllers, animated: true)
            }
        } else {
            // 隱藏標記分頁
            if var viewControllers = tabBarController.viewControllers, viewControllers.count > 2 {
                viewControllers.remove(at: 1) // 移除標記分頁（索引1）
                tabBarController.setViewControllers(viewControllers, animated: true)
                
                // 如果目前選取的是標記分頁，切換到首頁
                if tabBarController.selectedIndex >= viewControllers.count {
                    tabBarController.selectedIndex = 0
                }
            }
        }
        
        updateStatusLabel()
        updateToggleButtonTitle()
    }
    
    private func updateStatusLabel() {
        statusLabel.text = "標記分頁目前狀態：\(isBadgeTabVisible ? "顯示" : "隱藏")"
        statusLabel.textColor = isBadgeTabVisible ? .systemGreen : .systemRed
    }
    
    private func updateToggleButtonTitle() {
        let title = isBadgeTabVisible ? "隱藏標記分頁" : "顯示標記分頁"
        toggleButton.setTitle(title, for: .normal)
    }
}
