//
//  SignUpCoordinator.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

import UIKit

final class SignUpCoordinator {
    
    var navigationController: UINavigationController
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func start() {
        let isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")
        
        if isLoggedIn {
            moveToMainScreen()
        } else {
            moveToSignUp()
        }
    }
    
    func moveToSignUp() {
        let viewModel = SignUpViewModel(navigationDelegate: self)
        let viewController = SignUpViewController(viewModel: viewModel)
        navigationController.setViewControllers([viewController], animated: true)
    }
}

extension SignUpCoordinator: SignUpViewModelNavigationDelegate {
    
    func moveToMainScreen() {
        let mainCoordinator = MainCoordinator(navigationController: navigationController)
        mainCoordinator.start()
    }
}
