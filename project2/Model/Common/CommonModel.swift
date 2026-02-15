//
//  FavoriteTranslation.swift
//  project2
//
//  Created by Dinmukhammed Manap on 21.01.2026.
//

import Foundation

enum Language: String, CaseIterable, Codable {
    case arabic = "ar"
    case bulgarian = "bg"
    case chineseSimplified = "zh-Hans"
    case chineseTraditional = "zh-Hant"
    case croatian = "hr"
    case czech = "cs"
    case danish = "da"
    case dutch = "nl"
    case english = "en"
    case estonian = "et"
    case finnish = "fi"
    case french = "fr"
    case german = "de"
    case greek = "el"
    case hindi = "hi"
    case hungarian = "hu"
    case italian = "it"
    case japanese = "ja"
    case kazakh = "kk"
    case korean = "ko"
    case latvian = "lv"
    case lithuanian = "lt"
    case norwegian = "no"
    case polish = "pl"
    case portuguese = "pt"
    case romanian = "ro"
    case russian = "ru"
    case slovak = "sk"
    case slovenian = "sl"
    case spanish = "es"
    case swedish = "sv"
    case thai = "th"
    case turkish = "tr"
    case ukrainian = "uk"
    case uzbek = "uz"

    var title: String {
        switch self {
        case .arabic: return "العربية"
        case .bulgarian: return "Български"
        case .chineseSimplified: return "简体中文"
        case .chineseTraditional: return "繁體中文"
        case .croatian: return "Hrvatski"
        case .czech: return "Čeština"
        case .danish: return "Dansk"
        case .dutch: return "Nederlands"
        case .english: return "English"
        case .estonian: return "Eesti"
        case .finnish: return "Suomi"
        case .french: return "Français"
        case .german: return "Deutsch"
        case .greek: return "Ελληνικά"
        case .hindi: return "हिन्दी"
        case .hungarian: return "Magyar"
        case .italian: return "Italiano"
        case .japanese: return "日本語"
        case .kazakh: return "Қазақша"
        case .korean: return "한국어"
        case .latvian: return "Latviešu"
        case .lithuanian: return "Lietuvių"
        case .norwegian: return "Norsk"
        case .polish: return "Polski"
        case .portuguese: return "Português"
        case .romanian: return "Română"
        case .russian: return "Русский"
        case .slovak: return "Slovenčina"
        case .slovenian: return "Slovenščina"
        case .spanish: return "Español"
        case .swedish: return "Svenska"
        case .thai: return "ไทย"
        case .turkish: return "Türkçe"
        case .ukrainian: return "Українська"
        case .uzbek: return "O‘zbekcha"
        }
    }
}


struct TranslationDTO: Codable {
    let inputText: String
    
    let inputLanguage: Language
    let outputLanguage: Language
}

struct Translation: Codable, Equatable {
    let inputText: String
    let outputText: String
    
    let inputLanguage: Language
    let outputLanguage: Language
}

struct TranslateResponse: Codable {
    let data: DataContainer
}

struct DataContainer: Codable {
    let translations: [TranslationItem]
}

struct TranslationItem: Codable {
    let translatedText: String
}

struct APIResponse: Codable {
    let urls: Urls
}

struct Urls: Codable {
    let regular: String
}
