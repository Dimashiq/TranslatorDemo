//
//  CustomStackView.swift
//  project2
//
//  Created by Dinmukhammed Manap on 20.01.2026.
//

import UIKit

final class CustomStackView: UIStackView {
    override init(frame: CGRect) {
        super.init(frame: frame)
        translatesAutoresizingMaskIntoConstraints = false
        alignment = .fill
        axis = .vertical
        distribution = .fillEqually
        spacing = 16
    }
    
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
