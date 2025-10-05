//
//  Account.swift
//  Summa
//
//  Created by Christopher Julius on 04/10/25.
//

import Foundation
import SwiftData

@Model
class Account {
    @Attribute(.unique) var id: UUID
    var name: String
    var balance: Double
    var currency: Currency
    var accountType: AccountType
    var createdAt: Date
    var updatedAt: Date

    init(id: UUID = UUID(), name: String, balance: Double = 0.0, currency: Currency = Currency.IDR, accountType: AccountType = AccountType.cash, createdAt: Date = Date(), updatedAt: Date = Date()) {
        self.id = id
        self.name = name
        self.balance = balance
        self.currency = currency
        self.accountType = accountType
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }
    
    func updateBalance(by amount: Double) {
        balance += amount
        updatedAt = Date()
    }
}


enum Currency : String, Codable, CaseIterable {
    case USD
    case EUR
    case IDR
}

enum AccountType : String, Codable, CaseIterable {
    case cash
    case bank
    case creditCard = "credit_card"
    case investment
    case loan
    case other
}
