//
//  TranslatorViewInput.swift
//  project2
//
//  Created by Dinmukhammed Manap on 01.02.2026.
//

import UIKit

protocol TranslatorViewInput: AnyObject {
    func didChangeInputText(_ text: String)
    func didChangeInputLanguage(_ lang: Language)
    func didChangeOutputLanguage(_ lang: Language)
    
    func didAddBookmark(inputText: String, inputLang: Language, outputText: String, outputLang: Language)
    
    func didRequestBookmarks()
    func didRemoveBookmark(_ translation: Translation)
}
