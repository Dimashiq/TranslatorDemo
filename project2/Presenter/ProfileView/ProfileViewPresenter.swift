//
//  ProfileViewPresenter.swift
//  project2
//
//  Created by Dinmukhammed Manap on 15.01.2026.
//

import Foundation
import UIKit

final class ProfileViewPresenter: ProfileViewInput {
    let service: RandomPhotoServiceProtocol
    let preferences: UserPreferencesProtocol
    weak var output: ProfileViewOutput?

    init(service: RandomPhotoServiceProtocol, preferences: UserPreferencesProtocol) {
        self.service = service
        self.preferences = preferences
    }
    
    func didTapButton(completion: @escaping (UIImage?) -> Void) {
        service.fetchPhoto(completion: completion)
        output?.update()
    }
    
    func getValue() {
        for tag in 0...2 {
            output?.setValue(val: preferences.get(key: Constants.userDefaultsKey[tag]) ?? "", tag: tag)
        }
    }
    
    func didTextSaved(text: String, tag: Int) {
        preferences.save(text: text, key: Constants.userDefaultsKey[tag])
    }
}
