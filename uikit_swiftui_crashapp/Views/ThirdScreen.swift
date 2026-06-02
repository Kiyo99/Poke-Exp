//
//  ThirdScreen.swift
//  uikit_swiftui_crashapp
//
//  Created by Godsfavour Ngo Kio on 2026-06-01.
//

import UIKit

class ThirdScreen: UIViewController {
    let greetingText = UILabel()
    let navigateButton = UIButton()
    
    weak var coordinator: MainCoordinator?

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBrown
        setUpText()
        setUpButton()
    }
    
    func setUpText() {
        // add subview
        view.addSubview(greetingText)
        
        // configure properties
        greetingText.text = "Welcome to the third screen"
        greetingText.font = .systemFont(ofSize: 24, weight: .bold)
        
        // autolayout and activate
        greetingText.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            greetingText.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            greetingText.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
    
    func setUpButton() {
        // add subview
        view.addSubview(navigateButton)
        
        // Configure props
        navigateButton.configuration = .filled()
        navigateButton.configuration?.baseBackgroundColor = .systemOrange
        navigateButton.configuration?.title = "Go to the fourth screen"
        
        navigateButton.addTarget(self, action: #selector(goToSecondScreen), for: .touchUpInside)
        
        // auto layout and activate
        navigateButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            navigateButton.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            navigateButton.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            navigateButton.heightAnchor.constraint(equalToConstant: 50),
            navigateButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20)
        ])
    }
    
    @objc func goToSecondScreen() {
        coordinator?.showFourthScreen()
    }

}
