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
    weak var viewController: UIViewController?
    
    init(navigationController: UINavigationController, parentCoordinator: Coordinator?) {
        self.navigationController = navigationController
        self.parentCoordinator = parentCoordinator
    }
    
    func start() {
        let viewModel = SignUpViewModel(navigationDelegate: self)
        let viewController = SignUpViewController(viewModel: viewModel)
        self.viewController = viewController
        navigationController.setViewControllers([viewController], animated: true)
    }
}

extension SignUpCoordinator: SignUpViewModelNavigationDelegate {
    
    func tappedSubmit() {
        let coordinator = AssetDistributionCoordinator(navigationController: navigationController,
                                           parentCoordinator: self)
        childCoordinator.append(coordinator)
        coordinator.start()
    }
}
