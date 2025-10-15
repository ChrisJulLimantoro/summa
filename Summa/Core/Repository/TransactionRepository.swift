//
//  TransactionRepository.swift
//  Summa
//
//  Created by Christopher Julius on 11/10/25.
//

import Foundation

protocol TransactionRepository {
    func getAll() async throws -> [Transaction]
    func getByType(_ type: TransactionType) async throws -> [Transaction]
    func create(_ transaction: Transaction) async throws
    func update(_ transaction: Transaction) async throws
    func delete(_ id: UUID) async throws
}
