//
//  ViewController.swift
//  UIBarButtonItemStyleSample
//
//  Created by Ockey on 2026/06/13.
//

import UIKit

final class ViewController: UIViewController {
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)

        presentDefaultSheet()
    }

    private func presentDefaultSheet() {
        let sheetViewController = UIViewController()
        sheetViewController.view.backgroundColor = .systemBackground

        let closeButton = UIBarButtonItem(systemItem: .close)
        let doneButton = UIBarButtonItem(systemItem: .done)

        sheetViewController.navigationItem.leftBarButtonItem = closeButton
        sheetViewController.navigationItem.rightBarButtonItem = doneButton

        let navigationController = UINavigationController(rootViewController: sheetViewController)
        navigationController.isModalInPresentation = true
        present(navigationController, animated: true)
    }
}

#Preview {
    ViewController()
}
