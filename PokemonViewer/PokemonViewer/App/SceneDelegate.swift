//
//  SceneDelegate.swift
//  PokemonViewer
//
//  Created by Alex Lukashuk on 26.09.2025.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    
    // MARK: Properties
    // MARK: Window
    
    var window: UIWindow?
    
    // MARK: Navigation
    
    private(set) lazy var navigationController = UINavigationController(
        rootViewController: PokemonListController(
            viewModel: PokemonListControllerViewModel()
        )
    ).apply {
        let appearance = UINavigationBarAppearance()
        
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .black
        appearance.titleTextAttributes = [.foregroundColor: UIColor.white]
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor.white]
        appearance.shadowColor = .clear // прибрати лінію знизу, опціонально
        appearance.backgroundEffect = nil
        
        $0.navigationBar.standardAppearance = appearance
        $0.navigationBar.scrollEdgeAppearance = appearance
        $0.navigationBar.compactAppearance = appearance
        $0.navigationBar.isTranslucent = false
    }
    
    // MARK: Methods
    // MARK: Lifecycle

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        configureWindowScene(with: scene)
    }
    
    // MARK: Helpers
    
    private func configureWindowScene(with scene: UIScene) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        
        let window = UIWindow(windowScene: windowScene)
        
        self.window = window
        self.window?.rootViewController = navigationController
        self.window?.makeKeyAndVisible()
    }
}

