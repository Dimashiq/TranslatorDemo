//
//  TranslatorViewPresenter.swift
//  project2
//
//  Created by Dinmukhammed Manap on 01.02.2026.
//

import Foundation

final class TranslatorPresenter: TranslatorViewInput {
    let service: TranslatorServiceProtocol
    let preferences: UserTranslationPreferences
    
    weak var output: TranslatorViewOutput?
    
    private var inputLanguage: Language = .english
    private var outputLanguage: Language = .kazakh
    private var currentText: String = ""
    
    init(service: TranslatorServiceProtocol, preferences: UserTranslationPreferences) {
        self.service = service
        self.preferences = preferences
    }
    
    func didRequestBookmarks() {
        output?.showBookmarks(preferences.getBookmarks().reversed())
    }
    
    func didRemoveBookmark(_ translation: Translation) {
        preferences.removeBookmark(translation: translation)
        output?.showBookmarks(preferences.getBookmarks().reversed())
    }
    
    
    func didChangeInputText(_ text: String) {
        currentText = text
        translate()
    }
    
    func didChangeInputLanguage(_ lang: Language) {
        inputLanguage = lang
        translate()
    }
    
    func didChangeOutputLanguage(_ lang: Language) {
        outputLanguage = lang
        translate()
    }
    
    func didAddBookmark(inputText: String, inputLang: Language, outputText: String, outputLang: Language) {
        preferences.addBookmark(
            translation: Translation(
                inputText: inputText,
                outputText: outputText,
                inputLanguage: inputLang,
                outputLanguage: outputLang
            )
        )
        output?.showBookmarks(preferences.getBookmarks().reversed())
    }
    
    private func translate() {
        let text = currentText.trimmingCharacters(in: .whitespacesAndNewlines)
        if text.isEmpty {
            output?.setOutputText("")
            return
        }
        
        let dto = TranslationDTO(inputText: text, inputLanguage: inputLanguage, outputLanguage: outputLanguage)
        
        service.fetchTranslation(dto: dto) { [weak self] translated in
            self?.output?.setOutputText(translated ?? "")
        }
    }
}
