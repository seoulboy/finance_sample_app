//
//  StockListCoordinator.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/5/25.
//

import UIKit

final class StockListCoordinator: Coordinator {

    var navigationController: UINavigationController
    var childCoordinator = [Coordinator]()
    weak var parentCoordinator: Coordinator?
    weak var viewController: UIViewController?
    
    init(navigationController: UINavigationController, parentCoordinator: Coordinator) {
        self.navigationController = navigationController
        self.parentCoordinator = parentCoordinator
    }
    
    func start() {
        let viewModel = StockListViewModel(navigationDelegate: self)
        let viewController = StockListViewController(viewModel: viewModel)
        self.viewController = viewController
        navigationController.pushViewController(viewController, animated: true)
    }
}

extension StockListCoordinator: StockListNavigationDelegate {
    func tappedBackButton() {        
        parentCoordinator?.finishChild(coordinator: self)
    }
}
