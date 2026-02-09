//
//  NavigationTransparentBackground.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 09.02.2026.
//

import SwiftUI
import UIKit

struct NavigationTransparentBackground: UIViewControllerRepresentable {

    func makeUIViewController(context: Context) -> UIViewController {
        UIViewController()
    }

//    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {
//        DispatchQueue.main.async {
//            guard let nav = uiViewController.navigationController else { return }
//
//            nav.view.backgroundColor = .clear
//            nav.viewControllers.first?.view.backgroundColor = .clear
//            
//            uiViewController.view.superview?.backgroundColor = .clear
//        }
//    }
    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {
        DispatchQueue.main.async {
            // Пробиваємо максимально глибоко
            uiViewController.view.backgroundColor = .clear
            uiViewController.view.superview?.backgroundColor = .clear
            uiViewController.view.superview?.superview?.backgroundColor = .clear

            guard let nav = uiViewController.navigationController else { return }
            nav.view.backgroundColor = .clear
            nav.viewControllers.first?.view.backgroundColor = .clear

            nav.topViewController?.view.backgroundColor = .clear
        }
    }
}
