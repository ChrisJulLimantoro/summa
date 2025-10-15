//
//  AccountType.swift
//  Summa
//
//  Created by Christopher Julius on 11/10/25.
//

enum AccountType : String, Codable, CaseIterable {
    case cash
    case bank
    case creditCard = "credit_card"
    case investment
    case loan
    case other
}
