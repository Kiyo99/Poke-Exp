//
//  MainCoordinator.swift
//  uikit_swiftui_crashapp
//
//  Created by Godsfavour Ngo Kio on 2026-06-01.
//

import Foundation
import UIKit
import SwiftUI

class MainCoordinator: Coordinator {
    var childCoordinators = [Coordinator]()
    var navigationController: UINavigationController
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
//    func start() {
//        let viewController = FirstScreen()
//        viewController.coordinator = self
//        navigationController.navigationBar.prefersLargeTitles = true
//        navigationController.pushViewController(viewController, animated: true)
//    }
    
    func start() {
        showFourthScreen()
        navigationController.navigationBar.prefersLargeTitles = true
    }
    
    func showSecondScreen(title: String?) {
        let viewController = SecondScreen()
        viewController.title = title ?? "Second Screen"
        navigationController.pushViewController(viewController, animated: true)
    }
    
    func showThirdScreen() {
        let viewController = ThirdScreen()
        viewController.title = "Third Screen"
        viewController.coordinator = self
        navigationController.pushViewController(viewController, animated: true)
    }
    
    func showFourthScreen(){
        let viewController = FourthScreenVC()
        viewController.coordinator = self
        viewController.title = "Fourth Screen"
        navigationController.pushViewController(viewController, animated: true)
    }
    
    func showWebView(_ urlString: String){
        guard let url = URL(string: urlString), url.scheme != nil, url.host != nil else { return }
        let viewController = FifthScreenVC()
        viewController.url = url
        navigationController.pushViewController(viewController, animated: true)
    }
    
    func showPokemonList(){
        let viewController = UIHostingController(rootView: PokemonListScreen(
            onSelectPokemon: {[weak self] pokemon in
                guard let self = self else { return }
                print("Show Pokemon called \(pokemon.name)")
                self.showSecondScreen(title: pokemon.name)
            }
        ))
        navigationController.pushViewController(viewController, animated: true)
    }
}
