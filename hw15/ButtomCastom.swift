//
//  ButtomCastm.swift
//  hw15
//
//  Created by Виктория  on 19.08.25.
//
import UIKit

class ButtomCastom: UIButton {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        buttomCastom()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func buttomCastom() {
       backgroundColor = .darkGray
       layer.cornerRadius = 8
       heightAnchor.constraint(equalToConstant: 40).isActive = true
    }
    
}
