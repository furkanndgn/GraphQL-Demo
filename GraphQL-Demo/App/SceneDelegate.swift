//
//  SceneDelegate.swift
//  GraphQL-Demo
//
//  Created by Furkan Doğan on 27.08.2025.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        window = UIWindow(windowScene: windowScene)
        let viewModel = CountriesViewModel(countryService: CountryServiceApollo())
        let nav = UINavigationController(rootViewController: CountriesViewController(viewModel))
        window?.rootViewController = nav
        window?.makeKeyAndVisible()
    }
}

