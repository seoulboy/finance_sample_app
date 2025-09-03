//
//  MainCoordinator.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

import UIKit

final class MainCoordinator {
    
    var navigationController: UINavigationController
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func start() {
        let viewModel = MainViewModel()
        let viewController = MainViewController(viewModel: viewModel)
        navigationController.setViewControllers([viewController], animated: true)
    }
    
}
