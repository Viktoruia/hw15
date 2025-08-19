//
//  ViewController.swift
//  hw15
//
//  Created by Виктория  on 19.08.25.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
        
    private func setupUI() {
        view.backgroundColor = .lightGray
        
        let buttonStack = UIStackView()
        buttonStack.axis = .horizontal
        buttonStack.distribution = .fillEqually
        buttonStack.spacing = 20
        buttonStack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(buttonStack)
        
        NSLayoutConstraint.activate([
            buttonStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40),
            buttonStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            buttonStack.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -40),
        ])
        
        let buttom1 = ButtomCastom()
        buttom1.setTitle("Alert", for: .normal)
        buttonStack.addArrangedSubview(buttom1)
        buttom1.addTarget(self, action: #selector(alertOnTap), for: .touchUpInside)
        
        let buttom2 = ButtomCastom()
        buttom2.setTitle("Castom alert", for: .normal)
        buttonStack.addArrangedSubview(buttom2)
        buttom2.addTarget(self, action: #selector(castomAlert), for: .touchUpInside)
      
        
    
    }
    
    @objc private func alertOnTap() {
        let alert = UIAlertController(title: "Offer", message: "A set of 130 elements, perfecly fitting each other. Clicl, drag, resize, adapt, combine. A set of 130 elements, perfecitly fitting each other.", preferredStyle: .alert)
        
        let ignoreAlert = UIAlertAction(title: "IGNORE", style: .cancel)
        alert.addAction(ignoreAlert)
        
        let gotItAlert = UIAlertAction(title: "GOT IT", style: .default)
        alert.addAction(gotItAlert)
        
        present(alert, animated: true, completion: nil)
    }
    
    @objc private func castomAlert() {
        let castomAlertController = CastomAlertController()
        navigationController?.pushViewController(castomAlertController, animated: true)
    }


}


