//
//  TranslatorViewOutput.swift
//  project2
//
//  Created by Dinmukhammed Manap on 01.02.2026.
//

import Foundation

protocol TranslatorViewOutput: AnyObject {
    func setOutputText(_ text: String)
    func showBookmarks(_ bookmarks: [Translation])
}
