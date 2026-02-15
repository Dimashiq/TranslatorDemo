//
//  TranslatorService.swift
//  project2
//
//  Created by Dinmukhammed Manap on 28.01.2026.
//

import Foundation

protocol TranslatorServiceProtocol {
    func fetchTranslation(dto: TranslationDTO, completion: @escaping ((String?) -> Void))
}

final class TranslatorService: TranslatorServiceProtocol {
    
    let googleAPI = "AIzaSyA6LXpVqzH5iO8SEluTOhVlflwuca_7ONY"
    
    func fetchTranslation(dto: TranslationDTO, completion: @escaping ((String?) -> Void)) {
        let inputText = dto.inputText.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        let outputLanguage = dto.outputLanguage.rawValue
        let inputLanguage = dto.inputLanguage.rawValue
        
        let urlString =
        "https://translation.googleapis.com/language/translate/v2?q=\(inputText)&target=\(outputLanguage)&source=\(inputLanguage)&key=\(googleAPI)"
        guard let url = URL(string: urlString) else {
            return
        }
        let jsontask = URLSession.shared.dataTask(with: url) { data, _, error in
            guard let data = data, error == nil else {
                return
            }
            do {
                let result = try JSONDecoder().decode(TranslateResponse.self, from: data)
                let translated = result.data.translations.first?.translatedText ?? ""
                
                completion(translated)
            }
            catch {
                print(error)
            }
        }
        jsontask.resume()
    }
}

// get api
// finish this service
// inject MVP into Translation flow
// finish rest of translation screen except for tableview
// deadline 01.02 !)
