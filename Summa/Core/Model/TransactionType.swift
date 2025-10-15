//
//  TransactionType.swift
//  Summa
//
//  Created by Christopher Julius on 11/10/25.
//

import Foundation

enum TransactionType: String, Codable, CaseIterable {
    case expense
    case income
    case transfer
    case investmentBuy
    case investmentSell
    
    var localizedName: String {
        switch self {
        case .expense: return "expense".localized
        case .income: return "income".localized
        case .transfer: return "transfer".localized
        case .investmentBuy: return "investment_buy".localized
        case .investmentSell: return "investment_sell".localized
        }
    }
}
