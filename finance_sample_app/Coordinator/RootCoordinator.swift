//
//  RootCoordinator.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/4/25.
//

import UIKit

final class RootCoordinator: Coordinator {
    
    var navigationController: UINavigationController
    var childCoordinator = [Coordinator]()
    weak var parentCoordinator: Coordinator?
    weak var viewController: UIViewController?
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
        /// Root Coordinator는 가장 루트에 있기 때문에 예외적으로 parentCoordinator이 nil 입니다
        parentCoordinator = nil
    }
    
    func start() {
        let isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")
        
        if isLoggedIn {
            moveToMainScreen()
        } else {
            moveToSignUp()
        }
    }
    
    /// Root Coordinator는 가장 루트에 있기 때문에 예외적으로 stop 메서드 구현을 비워두었습니다
    func stop() {}
    
    func moveToMainScreen() {
        let coordinator = AssetDistributionCoordinator(navigationController: navigationController,
                                                       parentCoordinator: self)
        childCoordinator.append(coordinator)
        coordinator.start()
    }
    
    func moveToSignUp() {
        let coordinator = SignUpCoordinator(navigationController: navigationController,
                                            parentCoordinator: self)
        childCoordinator.append(coordinator)
        coordinator.start()
    }
}
