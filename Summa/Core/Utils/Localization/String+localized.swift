//
//  String+localized.swift
//  Summa
//
//  Created by Christopher Julius on 11/10/25.
//

import Foundation

extension String {
    var localized: String {
        NSLocalizedString(self, comment: "")
    }
}
