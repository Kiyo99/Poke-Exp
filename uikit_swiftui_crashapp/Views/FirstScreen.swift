//
//  FirstScreen.swift
//  uikit_swiftui_crashapp
//
//  Created by Godsfavour Ngo Kio on 2026-05-31.
//

import UIKit

class FirstScreen: UIViewController {
    
    // 1. Instantiate the view
    let nextButton = UIButton()
    let counterButton = UIButton()
    let welcomeText = UILabel()
    
    var counter: Int = 0 {
        didSet {
            counterButton.configuration?.title = "Changed to \(counter)"
        }
    }
    
    weak var coordinator: MainCoordinator?

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        // 5 set up to the view
        setupButton()
        setUpText()
        setupCounterButton()
        title = "First Screen"
    }
    
    func setupButton(){
        // 2 Add to view
        view.addSubview(nextButton)
        
        nextButton.configuration = .filled()
        nextButton.configuration?.baseBackgroundColor = .systemPink
        nextButton.configuration?.title = "Click Next"
        
        nextButton.addTarget(self, action: #selector(goToNextScreen), for: .touchUpInside)
        
        // 3 So we can use auto layout, for every single component
        nextButton.translatesAutoresizingMaskIntoConstraints = false
        
        // 4 auto layout code
        NSLayoutConstraint.activate([
            nextButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            nextButton.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            nextButton.widthAnchor.constraint(equalToConstant: 200),
            nextButton.heightAnchor.constraint(equalToConstant: 50)
        ])
        
    }
    
    func setUpText(){
        welcomeText.text = "Welcome, Favour!"
        welcomeText.textAlignment = .center
        welcomeText.font = .boldSystemFont(ofSize: 24)
        
        view.addSubview(welcomeText)
         
        // Use autolayout and activate
        welcomeText.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            welcomeText.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            welcomeText.centerYAnchor.constraint(equalTo: nextButton.topAnchor, constant: -20),
            welcomeText.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            welcomeText.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
        ])
    }
    
    func setupCounterButton(){
        counterButton.configuration = .filled()
        
        counterButton.configuration?.title = "Current number is: \(counter)"
        counterButton.configuration?.baseBackgroundColor = .systemBlue
        
        view.addSubview(counterButton)
        
        counterButton.addTarget(self, action: #selector(incrementCounter), for: .touchUpInside)
        
        counterButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            counterButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            counterButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            counterButton.widthAnchor.constraint(equalToConstant: 200),
            counterButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    @objc func goToNextScreen(){
        coordinator?.showSecondScreen(title: nil)
    }
    
    @objc func incrementCounter(){
        counter += 1
        if counter > 0 {
            coordinator?.showThirdScreen()
        }
    }


}

