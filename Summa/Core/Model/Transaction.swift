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
    var name: String
    var amount: Double
    var date: Date
    var notes: String?
    var type: TransactionType
    var category: Category
    var fromAccount: Account
    var toAccount: Account?
    var createdAt: Date
    var updatedAt: Date

    init(id: UUID = UUID(), name:String, amount: Double, date: Date = Date(),type: TransactionType = .expense, notes: String = "", category: Category, fromAccount: Account, toAccount: Account? = nil, createdAt: Date = Date(), updatedAt: Date = Date()) {
        self.id = id
        self.name = name
        self.amount = amount
        self.date = date
        self.notes = notes
        self.type = type
        self.category = category
        self.fromAccount = fromAccount
        self.toAccount = toAccount
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        // Automatically update the account balance when a transaction is created
        fromAccount.updateBalance(by: amount)
        if(toAccount != nil){
            toAccount?.updateBalance(by: -amount)
        }
    }
    
    // Method to update the transaction amount and adjust the account balance accordingly
    func updateAmount(to newAmount: Double) {
        let difference = newAmount - amount
        amount = newAmount
        fromAccount.updateBalance(by: difference)
        if(toAccount != nil){
            toAccount?.updateBalance(by: -difference)
        }
        updatedAt = Date()
    }
}
