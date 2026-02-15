//
//  CustomButton.swift
//  project2
//
//  Created by Dinmukhammed Manap on 15.01.2026.
//

import UIKit

class CustomButton: UIButton {
    override init(frame: CGRect) {
        super.init(frame: frame)
        translatesAutoresizingMaskIntoConstraints = false
        setTitle("Set random photo", for: .normal)
        setTitleColor(.white, for: .normal)
        backgroundColor = .systemBlue
        titleLabel?.font = UIFont.systemFont(ofSize: 17, weight: .semibold)
        layer.cornerRadius = 20
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
