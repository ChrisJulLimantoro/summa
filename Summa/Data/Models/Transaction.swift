//
//  Transaction.swift
//  Summa
//
//  Created by Christopher Julius on 04/10/25.
//

import Foundation
import SwiftData

@Model
class Transaction {
    @Attribute(.unique) var id: UUID
    var amount: Double
    var date: Date
    var detail: String
    var type: TransactionType
    var category: Category
    var account: Account
    var createdAt: Date
    var updatedAt: Date

    init(id: UUID = UUID(), amount: Double, date: Date = Date(), detail: String = "", category: Category, account: Account, createdAt: Date = Date(), updatedAt: Date = Date()) {
        self.id = id
        self.amount = amount
        self.date = date
        self.detail = detail
        self.type = amount >= 0 ? .income : .expense
        self.category = category
        self.account = account
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        // Automatically update the account balance when a transaction is created
        account.updateBalance(by: amount)
    }
    
    // Method to update the transaction amount and adjust the account balance accordingly
    func updateAmount(to newAmount: Double) {
        let difference = newAmount - amount
        amount = newAmount
        account.updateBalance(by: difference)
        updatedAt = Date()
    }
}

enum Category: String, Codable, CaseIterable {
    case food
    case transport
    case entertainment
    case utilities
    case health
    case other
}

enum TransactionType: String, Codable {
    case income
    case expense
}
