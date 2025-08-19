//
//  CastomAlertController.swift
//  hw15
//
//  Created by Виктория  on 19.08.25.
//
import UIKit

class CastomAlertController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .lightGray
        setupUI()
    }
    
    private func setupUI() {
        let viewList = UIView()
        viewList.backgroundColor = .white
        viewList.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(viewList)
        
        NSLayoutConstraint.activate([
            viewList.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            viewList.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            viewList.heightAnchor.constraint(equalToConstant: 200),
            viewList.widthAnchor.constraint(equalToConstant: 350)
        ])
        
        
        let castomStack = UIStackView()
        castomStack.axis = .vertical
        castomStack.spacing = 10
        castomStack.distribution = .fillEqually
        castomStack.backgroundColor = .white
        castomStack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(castomStack)
        
        NSLayoutConstraint.activate([
            castomStack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            castomStack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            castomStack.heightAnchor.constraint(equalToConstant: 180),
            castomStack.widthAnchor.constraint(equalToConstant: 330)
        ])
        
        
        
        let titleLabel = LabelCastom()
        titleLabel.text = "Offer"
        titleLabel.font = .boldSystemFont(ofSize: 30)
        
        let textBodyLabel = LabelCastom()
        textBodyLabel.text = "A set of 130 elements, perfecly fitting each other. Clicl, drag, resize, adapt, combine. A set of 130 elements, perfecitly fitting each other."
        textBodyLabel.numberOfLines = 0
        textBodyLabel.font = UIFont(name: "ArialMT", size: 15)
        textBodyLabel.textColor = .systemGray2
        
        let buttonStack = UIStackView()
        buttonStack.axis = .horizontal
        buttonStack.spacing = 10
        buttonStack.distribution = .fillEqually
        buttonStack.translatesAutoresizingMaskIntoConstraints = false
        castomStack.addSubview(buttonStack)
        
        let buttonIgnore = UIButton()
        buttonIgnore.backgroundColor = .darkGray
        buttonIgnore.setTitle("IGNORE", for: .normal)
        buttonIgnore.addTarget(self, action: #selector(tapOnViewController), for: .touchUpInside)
        
        let buttonGotIt = UIButton()
        buttonGotIt.backgroundColor = .systemGreen
        buttonGotIt.setTitle("GOT IT", for: .normal)
        buttonGotIt.addTarget(self, action: #selector(tapOnViewController), for: .touchUpInside)
        
        [buttonIgnore, buttonGotIt].forEach {
            buttonStack.addArrangedSubview($0)
        }
        
        [titleLabel, textBodyLabel, buttonStack].forEach {
            castomStack.addArrangedSubview($0)
        }
    }
    @objc private func tapOnViewController() {
        let viewController = ViewController()
        
        navigationController?.pushViewController(viewController, animated: true)
    }
    
}
