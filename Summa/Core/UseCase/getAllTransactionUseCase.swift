//
//  getAllTransactionUseCase.swift
//  Summa
//
//  Created by Christopher Julius on 11/10/25.
//

protocol GetAllTransactionUseCase {
    func execute() async throws -> [Transaction]
}

final class GetAllTransactionUseCaseImpl: GetAllTransactionUseCase {
    private let repository: TransactionRepository
    
    init(repository: TransactionRepository) {
        self.repository = repository
    }
    
    func execute() async throws -> [Transaction] {
        return try await repository.getAll()
    }
}
