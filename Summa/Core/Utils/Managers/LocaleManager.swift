//
//  CurrencyManager.swift
//  Summa
//
//  Created by Christopher Julius on 07/10/25.
//

import Foundation

final class LocaleManager {
    static let shared = LocaleManager()
    private let localeKey = "preferredLocale"
    
    private init() {}
    
    /// Save locale identifier like "id_ID", "en_US", "fr_FR"
    func setLocale(_ identifier: String) {
        UserDefaults.standard.set(identifier, forKey: localeKey)
    }
    
    /// Fetch locale, default to current device locale
    func getLocale() -> Locale {
        if let id = UserDefaults.standard.string(forKey: localeKey) {
            return Locale(identifier: id)
        } else {
            return Locale.current
        }
    }
}
