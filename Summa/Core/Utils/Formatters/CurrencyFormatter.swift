//
//  CurrencyFormatter.swift
//  Summa
//
//  Created by Christopher Julius on 07/10/25.
//

import Foundation

struct CurrencyFormatter {
    static func string(from value: Double) -> String {
        let locale = LocaleManager.shared.getLocale()
        let formatter = NumberFormatter()
        
        formatter.numberStyle = .currency
        formatter.maximumFractionDigits = 2
        formatter.minimumFractionDigits = 2
        formatter.usesGroupingSeparator = true
        formatter.locale = locale

        return formatter.string(from: NSNumber(value: value)) ?? "\(value)"
    }
}

