//
//  Coordinator.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/4/25.
//

import UIKit

protocol Coordinator: AnyObject {
    var navigationController: UINavigationController { get set }
    var parentCoordinator: Coordinator? { get }
    var childCoordinator: [Coordinator] { get set }
    
    func start()
    func stop()
}

extension Coordinator {
    func finishChild(coordinator: Coordinator) {
        childCoordinator.removeAll { $0 === coordinator }
        coordinator.stop()
    }
}
