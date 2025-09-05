//
//  CoordinatingViewController.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/5/25.
//

import UIKit

protocol BackNavigationConfigurable {
    func tappedBackButton()
}

extension BackNavigationConfigurable where Self: UIViewController {
    func setBackButton() {
        navigationItem.hidesBackButton = true
        let backButton = UIBarButtonItem(image: UIImage(systemName: "arrow.left"),
                                         primaryAction: UIAction(handler: { [weak self] _ in self?.tappedBackButton() }))
        backButton.tintColor = .label
        navigationItem.leftBarButtonItem = backButton
    }
}
