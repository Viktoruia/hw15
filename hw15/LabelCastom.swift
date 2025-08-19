//
//  LabelCastom.swift
//  hw15
//
//  Created by Виктория  on 19.08.25.
//
import UIKit

class LabelCastom: UILabel {
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        textAlignment = .center
    }
    
}
