//
//  SignUpCoordinator.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

import UIKit

final class SignUpCoordinator: Coordinator {
    
    var navigationController: UINavigationController
    var childCoordinator = [Coordinator]()
    weak var parentCoordinator: Coordinator?
    
    init(navigationController: UINavigationController, parentCoordinator: Coordinator?) {
        self.navigationController = navigationController
        self.parentCoordinator = parentCoordinator
    }
    
    func start() {
        let viewModel = SignUpViewModel(navigationDelegate: self)
        let viewController = SignUpViewController(viewModel: viewModel)
        navigationController.setViewControllers([viewController], animated: true)
    }
    
    func stop() {
        parentCoordinator?.finishChild(coordinator: self)
    }
}

extension SignUpCoordinator: SignUpViewModelNavigationDelegate {
    
    func moveToMainScreen() {
        let mainCoordinator = MainCoordinator(navigationController: navigationController,
                                              parentCoordinator: self)
        mainCoordinator.start()
        childCoordinator.append(mainCoordinator)
    }
}
