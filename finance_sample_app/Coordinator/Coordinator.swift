//
//  Coordinator.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/4/25.
//

import UIKit

protocol Coordinator: AnyObject {
    var navigationController: UINavigationController { get set }
    var childCoordinator: [Coordinator] { get set }
    var parentCoordinator: Coordinator? { get }
    var viewController: UIViewController? { get set }
    
    func start()
    func stop()
}

extension Coordinator {
    func finishChild(coordinator: Coordinator) {
//        guard let index = childCoordinator.firstIndex(where: { $0 === coordinator }) else { return }
//        let removedCoordinator = childCoordinator.remove(at: index)
        childCoordinator.removeAll(where: { $0 === coordinator })
        coordinator.stop()
    }
    
    func stop() {
        if let viewController = viewController {
            if navigationController.viewControllers.contains(viewController) {
                navigationController.popToViewController(viewController, animated: false)
                navigationController.popViewController(animated: true)
            }
        }
    }
}
