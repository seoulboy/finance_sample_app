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

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        window = UIWindow()
        window?.rootViewController = SignUpViewController()
        window?.makeKeyAndVisible()
        return true
    }
}

