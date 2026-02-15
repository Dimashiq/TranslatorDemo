//
//  ProfileViewPresenterDelegate.swift
//  project2
//
//  Created by Dinmukhammed Manap on 15.01.2026.
//

import Foundation

protocol ProfileViewOutput: AnyObject {
    func update()
    func setValue(val: String, tag: Int)
}
