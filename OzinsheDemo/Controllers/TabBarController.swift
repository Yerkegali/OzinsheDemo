//
//  TabBarController.swift
//  OzinsheDemo
//
//  Created by Yerkegali Abubakirov on 17.04.2026.
//

import UIKit

class TabBarController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white
        setupTabs()
        
    }
    
    
    func setupTabs() {
        
        let homeVC = HomeController()
        let searchVC = SearchController()
        let favoriteVC = FavoriteController()
        let profileVC = ProfileController()
        
        homeVC.tabBarItem = UITabBarItem(title: "", image: UIImage(named: "Home"), selectedImage: UIImage(named: "HomeSelected"))
        searchVC.tabBarItem = UITabBarItem(title: "", image: UIImage(named: "Search"), selectedImage: UIImage(named: "SearchSelected"))
        favoriteVC.tabBarItem = UITabBarItem(title: "", image: UIImage(named: "Favorite"), selectedImage: UIImage(named: "FavoriteSelected"))
        profileVC.tabBarItem = UITabBarItem(title: "", image: UIImage(named: "Profile"), selectedImage: UIImage(named: "ProfileSelected"))

        setViewControllers([homeVC, searchVC, favoriteVC, profileVC], animated: true)
        
        
    }

}
