//
//  AppDelegate.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

import UIKit

@main
final class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?
    var coordinator: Coordinator?

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        window = UIWindow()
        
        let navigationController = UINavigationController()
        self.coordinator = RootCoordinator(navigationController: navigationController)
        
        window?.rootViewController = navigationController
        window?.makeKeyAndVisible()
        coordinator?.start()
        
        return true
    }
}

