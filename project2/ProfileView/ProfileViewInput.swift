//
//  ProfileViewControllerDelegate.swift
//  project2
//
//  Created by Dinmukhammed Manap on 15.01.2026.
//

import UIKit

protocol ProfileViewInput: AnyObject {
    func didTapButton(completion: @escaping (UIImage?) -> Void)
    func getValue()
    func didTextSaved(text: String, tag: Int)
}

