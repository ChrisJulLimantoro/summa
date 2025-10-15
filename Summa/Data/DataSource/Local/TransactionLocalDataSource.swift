import Foundation
import SwiftData

protocol TransactionLocalDataSource {
    func getAll() async throws -> [Transaction]
    func getByType(_ type: TransactionType) async throws -> [Transaction]
    func create(_ transaction: Transaction) async throws
    func update(_ transaction: Transaction) async throws
    func delete(_ id: UUID) async throws
}

final class TransactionLocalDataSourceImpl: TransactionLocalDataSource {
    
    func getAll() async throws -> [Transaction] {
        try await MainActor.run {
            let context = DataController.shared.context
            let descriptor = FetchDescriptor<Transaction>()
            return try context.fetch(descriptor)
        }
    }
    
    func getByType(_ type: TransactionType) async throws -> [Transaction] {
        try await MainActor.run {
            let context = DataController.shared.context
            let descriptor = FetchDescriptor<Transaction>(
                predicate: #Predicate { $0.type == type }
            )
            return try context.fetch(descriptor)
        }
    }
    
    func create(_ transaction: Transaction) async throws {
        try await MainActor.run {
            let context = DataController.shared.context
            context.insert(transaction)
            try context.save()
        }
    }
    
    func update(_ transaction: Transaction) async throws {
        try await MainActor.run {
            let context = DataController.shared.context
            let idToFind = transaction.id
            if let existing = try context.fetch(FetchDescriptor<Transaction>(
                predicate: #Predicate { $0.id == idToFind }
            )).first {
                existing.name = transaction.name
                existing.amount = transaction.amount
                existing.type = transaction.type
                existing.date = transaction.date
                existing.notes = transaction.notes
                existing.fromAccount = transaction.fromAccount
                existing.toAccount = transaction.toAccount
                try context.save()
            }
        }
    }
    
    func delete(_ id: UUID) async throws {
        try await MainActor.run {
            let context = DataController.shared.context
            if let existing = try context.fetch(FetchDescriptor<Transaction>(
                predicate: #Predicate { $0.id == id }
            )).first {
                context.delete(existing)
                try context.save()
            }
        }
    }
}
