//
//  UserPreferences.swift
//  project2
//
//  Created by Dinmukhammed Manap on 28.01.2026.
//

import Foundation

struct Constants {
    static let userDefaultsKey: [String] = ["name", "username", "phonenumber"]
    static let bookmarks = "user.bookmarks.translations"
}

protocol UserPreferencesProtocol {
    func save(text: String, key: String)
    func get(key: String) -> String?
}

protocol UserTranslationPreferences {
    func addBookmark(translation: Translation)
    func removeBookmark(translation: Translation)
    func getBookmarks() -> [Translation]
}

final class UserPreferences: UserPreferencesProtocol {
    private var udm = UserDefaults.standard
    
    func save(text: String, key: String) {
        udm.set(text, forKey: key)
    }
    
    func get(key: String) -> String? {
        return udm.string(forKey: key)
    }
}

extension UserPreferences: UserTranslationPreferences {
    func addBookmark(translation: Translation) {
        var bookmarks = getBookmarks()

        guard validateTranslation(translation) else { return }
        bookmarks.append(translation)

        saveBookmarks(bookmarks)
    }

    func removeBookmark(translation: Translation) {
        let bookmarks = getBookmarks()
            .filter { $0 != translation }

        saveBookmarks(bookmarks)
    }

    func getBookmarks() -> [Translation] {
        guard let data = udm.data(forKey: Constants.bookmarks) else {
            return []
        }

        return (try? JSONDecoder().decode([Translation].self, from: data)) ?? []
    }

    private func saveBookmarks(_ bookmarks: [Translation]) {
        guard let data = try? JSONEncoder().encode(bookmarks) else { return }
        udm.set(data, forKey: Constants.bookmarks)
    }
    
    private func validateTranslation(_ translation: Translation) -> Bool {
        let bookmarks = getBookmarks()

        guard !bookmarks.contains(translation), !translation.inputText.isEmpty else {
            return false
        }
        
        return true
    }
}

