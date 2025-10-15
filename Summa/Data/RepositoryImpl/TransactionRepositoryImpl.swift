//
//  TransactionRepositoryImpl.swift
//  Summa
//
//  Created by Christopher Julius on 11/10/25.
//

import Foundation

final class TransactionRepositoryImpl: TransactionRepository {
    private let localDataSource: TransactionLocalDataSource
    
    init(localDataSource: TransactionLocalDataSource) {
        self.localDataSource = localDataSource
    }
    
    func getAll() async throws -> [Transaction] {
        try await localDataSource.getAll()
    }
    
    func getByType(_ type: TransactionType) async throws -> [Transaction] {
        try await localDataSource.getByType(type)
    }
    
    func create(_ transaction: Transaction) async throws {
        try await localDataSource.create(transaction)
    }
    
    func update(_ transaction: Transaction) async throws {
        try await  localDataSource.update(transaction)
    }
    
    func delete(_ id: UUID) async throws {
        try await localDataSource.delete(id)
    }
}
