//
//  MainCoordinator.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

import UIKit

final class MainCoordinator: Coordinator {
    
    var navigationController: UINavigationController
    var childCoordinator = [Coordinator]()
    weak var parentCoordinator: Coordinator?
    
    init(navigationController: UINavigationController, parentCoordinator: Coordinator) {
        self.navigationController = navigationController
        self.parentCoordinator = parentCoordinator
    }
    
    func start() {
        let viewModel = MainViewModel(navigationDelegate: self)
        let viewController = MainViewController(viewModel: viewModel)
        navigationController.setViewControllers([viewController], animated: true)
    }
    
    func stop() {
        parentCoordinator?.finishChild(coordinator: self)
    }
}

extension MainCoordinator: MainViewModelNavigationDelegate {
    func moveToAssetDetail() {}
}
